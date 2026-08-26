package com.mavenopen.admin.framework.interceptor;

import cn.hutool.crypto.digest.DigestUtil;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.mavenopen.admin.framework.common.Result;
import com.mavenopen.admin.framework.filter.CachedBodyFilter;
import com.mavenopen.admin.modules.system.service.ISysSettingService;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.util.ContentCachingRequestWrapper;

import java.nio.charset.StandardCharsets;
import java.util.Set;

/**
 * 接口签名 + 时间戳校验（开启后强制校验，不因 Token 跳过）
 * <p>
 * Header: X-Timestamp, X-Nonce, X-Sign
 * Sign = MD5(timestamp + nonce + secret + METHOD + uri + body)
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class ApiSignInterceptor implements HandlerInterceptor {

    private static final Set<String> SKIP_PREFIX = Set.of(
            "/admin/",
            "/auth/",
            "/system/setting",
            "/druid/",
            "/doc.html",
            "/swagger",
            "/v3/api-docs",
            "/actuator/",
            "/file/",
            "/error",
            "/sqlLog",
            "/sql-log"
    );

    private final ISysSettingService settingService;
    private final ObjectMapper objectMapper = new ObjectMapper();

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        if (!settingService.isSignEnabled()) {
            return true;
        }
        if ("OPTIONS".equalsIgnoreCase(request.getMethod())) {
            return true;
        }

        String uri = stripContext(request);
        for (String prefix : SKIP_PREFIX) {
            if (uri.startsWith(prefix)) {
                return true;
            }
        }

        String timestamp = request.getHeader("X-Timestamp");
        String nonce = request.getHeader("X-Nonce");
        String sign = request.getHeader("X-Sign");
        if (!StringUtils.hasText(timestamp) || !StringUtils.hasText(nonce) || !StringUtils.hasText(sign)) {
            writeError(response, "缺少签名头：X-Timestamp / X-Nonce / X-Sign");
            return false;
        }

        long ts;
        try {
            ts = Long.parseLong(timestamp);
        } catch (NumberFormatException e) {
            writeError(response, "时间戳格式错误");
            return false;
        }
        long expireMs = settingService.getSignExpireSeconds() * 1000L;
        if (Math.abs(System.currentTimeMillis() - ts) > expireMs) {
            writeError(response, "请求已过期，请校准时间后重试");
            return false;
        }

        String body = readBody(request);
        String method = request.getMethod().toUpperCase();
        String payload = timestamp + nonce + settingService.getSignSecret() + method + uri + body;
        String expect = DigestUtil.md5Hex(payload);
        if (!expect.equalsIgnoreCase(sign)) {
            log.warn("签名校验失败 method={} uri={} bodyLen={} expect={} actual={}",
                    method, uri, body.length(), expect, sign);
            writeError(response, "签名校验失败");
            return false;
        }
        return true;
    }

    private String stripContext(HttpServletRequest request) {
        String uri = request.getRequestURI();
        String ctx = request.getContextPath();
        if (StringUtils.hasText(ctx) && uri.startsWith(ctx)) {
            uri = uri.substring(ctx.length());
        }
        // 统一去掉末尾多余斜杠（根路径除外）
        if (uri.length() > 1 && uri.endsWith("/")) {
            uri = uri.substring(0, uri.length() - 1);
        }
        return uri;
    }

    private String readBody(HttpServletRequest request) {
        try {
            String contentType = request.getContentType();
            if (contentType != null && contentType.toLowerCase().startsWith(MediaType.MULTIPART_FORM_DATA_VALUE)) {
                return "";
            }
            String method = request.getMethod();
            if ("GET".equalsIgnoreCase(method) || "HEAD".equalsIgnoreCase(method) || "DELETE".equalsIgnoreCase(method)) {
                return "";
            }

            // 可能被 ApiLogFilter 等再次包装，需解开找到 CachedBody
            CachedBodyFilter.CachedBodyHttpServletRequest cached = findCachedBodyRequest(request);
            if (cached != null) {
                return cached.getCachedBodyAsString();
            }

            if (request instanceof ContentCachingRequestWrapper wrapper) {
                byte[] buf = wrapper.getContentAsByteArray();
                if (buf.length > 0) {
                    return new String(buf, StandardCharsets.UTF_8);
                }
            }
            return "";
        } catch (Exception e) {
            log.debug("读取签名 body 失败: {}", e.getMessage());
            return "";
        }
    }

    private CachedBodyFilter.CachedBodyHttpServletRequest findCachedBodyRequest(HttpServletRequest request) {
        HttpServletRequest current = request;
        int depth = 0;
        while (current != null && depth < 16) {
            if (current instanceof CachedBodyFilter.CachedBodyHttpServletRequest cached) {
                return cached;
            }
            if (current instanceof jakarta.servlet.http.HttpServletRequestWrapper wrapper) {
                ServletRequest parent = wrapper.getRequest();
                if (parent instanceof HttpServletRequest httpParent) {
                    current = httpParent;
                    depth++;
                    continue;
                }
            }
            break;
        }
        return null;
    }

    private void writeError(HttpServletResponse response, String message) throws Exception {
        response.setStatus(401);
        response.setContentType("application/json;charset=UTF-8");
        response.getWriter().write(objectMapper.writeValueAsString(Result.error(401, message)));
    }
}
