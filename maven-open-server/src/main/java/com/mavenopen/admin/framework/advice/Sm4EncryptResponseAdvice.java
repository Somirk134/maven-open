package com.mavenopen.admin.framework.advice;

import com.alibaba.fastjson2.JSON;
import com.mavenopen.admin.framework.common.Result;
import com.mavenopen.admin.framework.util.Sm4Utils;
import com.mavenopen.admin.modules.system.service.ISysSettingService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.core.MethodParameter;
import org.springframework.http.MediaType;
import org.springframework.http.converter.HttpMessageConverter;
import org.springframework.http.server.ServerHttpRequest;
import org.springframework.http.server.ServerHttpResponse;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.servlet.mvc.method.annotation.ResponseBodyAdvice;

import java.util.List;

/**
 * 响应体 SM4 加密：开启后 data 字段加密为 hex 密文，并标记 encrypted=true
 */
@Slf4j
@RestControllerAdvice
@RequiredArgsConstructor
public class Sm4EncryptResponseAdvice implements ResponseBodyAdvice<Object> {

    /**
     * 不加密的路径前缀（去掉 context-path 后匹配）
     */
    private static final List<String> SKIP_PREFIXES = List.of(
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

    @Override
    public boolean supports(MethodParameter returnType, Class<? extends HttpMessageConverter<?>> converterType) {
        return true;
    }

    @Override
    @SuppressWarnings("unchecked")
    public Object beforeBodyWrite(Object body,
                                  MethodParameter returnType,
                                  MediaType selectedContentType,
                                  Class<? extends HttpMessageConverter<?>> selectedConverterType,
                                  ServerHttpRequest request,
                                  ServerHttpResponse response) {
        if (!(body instanceof Result<?> result)) {
            return body;
        }
        try {
            if (!settingService.isEncryptEnabled()) {
                return body;
            }
        } catch (Exception e) {
            log.warn("读取加密开关失败，跳过响应加密: {}", e.getMessage());
            return body;
        }
        if (Boolean.TRUE.equals(result.getEncrypted())) {
            return body;
        }
        // 无业务数据无需加密
        if (result.getData() == null) {
            return body;
        }

        String path = normalizePath(request.getURI().getPath());
        if (shouldSkip(path)) {
            return body;
        }

        try {
            Object data = result.getData();
            String plain = data instanceof String s ? s : JSON.toJSONString(data);
            String cipher = Sm4Utils.encryptHex(plain, settingService.getSm4Key());
            Result<Object> encrypted = Result.success(result.getMessage(), cipher);
            encrypted.setEncrypted(true);
            encrypted.setCode(result.getCode());
            response.getHeaders().set("X-Encrypted", "SM4");
            return encrypted;
        } catch (Exception e) {
            log.error("响应SM4加密失败 path={}: {}", path, e.getMessage(), e);
            // 加密失败时不回退明文，避免误以为已加密
            Result<Object> fail = Result.error(500, "响应加密失败");
            fail.setEncrypted(false);
            return fail;
        }
    }

    private String normalizePath(String path) {
        if (!StringUtils.hasText(path)) {
            return "";
        }
        // 去掉可能的 context-path /api
        if (path.startsWith("/api/")) {
            path = path.substring(4);
        } else if ("/api".equals(path)) {
            path = "/";
        }
        return path;
    }

    private boolean shouldSkip(String path) {
        if (!StringUtils.hasText(path)) {
            return true;
        }
        for (String prefix : SKIP_PREFIXES) {
            if (path.startsWith(prefix)) {
                return true;
            }
        }
        return false;
    }
}
