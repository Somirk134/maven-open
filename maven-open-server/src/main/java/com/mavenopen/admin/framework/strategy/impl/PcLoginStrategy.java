package com.mavenopen.admin.framework.strategy.impl;

import cn.dev33.satoken.stp.SaLoginModel;
import cn.dev33.satoken.stp.SaTokenInfo;
import cn.dev33.satoken.stp.StpUtil;
import com.mavenopen.admin.common.enums.LoginType;
import com.mavenopen.admin.common.request.LoginRequest;
import com.mavenopen.admin.common.response.LoginResponse;
import com.mavenopen.admin.framework.exception.BusinessException;
import com.mavenopen.admin.framework.service.LoginCaptchaService;
import com.mavenopen.admin.framework.service.LoginLockService;
import com.mavenopen.admin.framework.strategy.LoginStrategy;
import com.mavenopen.admin.framework.util.IpUtils;
import com.mavenopen.admin.framework.util.LoginIdUtils;
import com.mavenopen.admin.framework.util.PasswordUtils;
import com.mavenopen.admin.modules.system.entity.SysUser;
import com.mavenopen.admin.modules.system.mapper.SysUserMapper;
import com.mavenopen.admin.modules.system.service.ISysLoginInfoService;
import com.mavenopen.admin.modules.system.service.ISysSettingService;
import jakarta.servlet.http.HttpServletRequest;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

/**
 * PC端登录策略
 */
@Slf4j
@Component
public class PcLoginStrategy implements LoginStrategy {

    private static final long REMEMBER_ME_TIMEOUT = 30L * 24 * 60 * 60;

    @Autowired
    private SysUserMapper sysUserMapper;

    @Autowired
    private ISysLoginInfoService sysLoginInfoService;

    @Autowired
    private ISysSettingService settingService;

    @Autowired
    private LoginCaptchaService loginCaptchaService;

    @Autowired
    private LoginLockService loginLockService;

    @Override
    public LoginType getLoginType() {
        return LoginType.PC;
    }

    @Override
    public LoginResponse login(LoginRequest loginRequest) {
        if (!validateLoginRequest(loginRequest)) {
            throw BusinessException.of("登录参数验证失败");
        }

        String username = getUserIdentifier(loginRequest);

        loginLockService.checkLocked(username);
        validateCaptcha(loginRequest, username);

        SysUser user = sysUserMapper.selectByUsername(username);

        try {
            checkUserStatus(user, username, loginRequest.getPassword());
        } catch (BusinessException e) {
            loginLockService.recordFailure(username);
            throw e;
        }

        String loginId = LoginIdUtils.sysUser(user.getId());
        if (settingService.isLoginSingleDevice()) {
            StpUtil.kickout(loginId);
        }

        SaLoginModel loginModel = buildLoginModel(loginRequest);
        StpUtil.login(loginId, loginModel);

        loginLockService.clearFailure(username);

        SaTokenInfo tokenInfo = StpUtil.getTokenInfo();
        updateUserLoginInfo(user);
        recordLoginInfo(username, "1", "PC端登录成功");

        LoginResponse response = new LoginResponse();
        response.setToken(tokenInfo.getTokenValue());
        response.setTokenType("Bearer");
        response.setExpiresIn(tokenInfo.getTokenTimeout());
        response.setLoginType(getLoginType().getCode());

        user.setPassword(null);
        response.setSysUserInfo(user);

        Map<String, Object> extraInfo = new HashMap<>();
        extraInfo.put("loginTime", LocalDateTime.now());
        extraInfo.put("clientType", "PC");
        extraInfo.put("rememberMe", Boolean.TRUE.equals(loginRequest.getRememberMe()));
        response.setExtraInfo(extraInfo);

        log.info("PC端用户 {} 登录成功，用户ID: {}", username, user.getId());
        return response;
    }

    private SaLoginModel buildLoginModel(LoginRequest loginRequest) {
        SaLoginModel model = new SaLoginModel();
        boolean rememberMe = Boolean.TRUE.equals(loginRequest.getRememberMe())
                && settingService.isLoginRememberMeEnabled();
        if (rememberMe) {
            model.setTimeout(REMEMBER_ME_TIMEOUT);
            model.setIsLastingCookie(true);
        }
        return model;
    }

    private void validateCaptcha(LoginRequest loginRequest, String username) {
        if (!settingService.isLoginCaptchaEnabled()) {
            return;
        }
        if (!loginCaptchaService.validate(loginRequest.getCaptchaUuid(), loginRequest.getCaptcha())) {
            recordLoginInfo(username, "0", "验证码错误");
            loginLockService.recordFailure(username);
            throw BusinessException.of("验证码错误或已过期");
        }
    }

    @Override
    public boolean validateLoginRequest(LoginRequest loginRequest) {
        return StringUtils.hasText(loginRequest.getUsername())
                && StringUtils.hasText(loginRequest.getPassword());
    }

    @Override
    public String getUserIdentifier(LoginRequest loginRequest) {
        return loginRequest.getUsername().trim();
    }

    private void checkUserStatus(SysUser user, String username, String password) {
        if (user == null) {
            recordLoginInfo(username, "0", "用户不存在");
            throw BusinessException.of("用户名或密码错误");
        }

        if (!checkPassword(password, user.getPassword())) {
            recordLoginInfo(username, "0", "密码错误");
            throw BusinessException.of("用户名或密码错误");
        }

        if (user.getStatus() == null || user.getStatus() == 0) {
            recordLoginInfo(username, "0", "用户已被禁用");
            throw BusinessException.of("用户已被禁用，请联系管理员");
        }

        if (user.getIsDeleted() != null && user.getIsDeleted() == 1) {
            recordLoginInfo(username, "0", "用户已被删除");
            throw BusinessException.of("用户不存在");
        }
    }

    private boolean checkPassword(String inputPassword, String storedPassword) {
        if (!StringUtils.hasText(inputPassword) || !StringUtils.hasText(storedPassword)) {
            return false;
        }
        return PasswordUtils.matches(inputPassword, storedPassword);
    }

    private void updateUserLoginInfo(SysUser user) {
        try {
            user.setLastLoginTime(LocalDateTime.now());
            sysUserMapper.update(user);
        } catch (Exception e) {
            log.error("更新用户登录信息失败", e);
        }
    }

    private void recordLoginInfo(String username, String status, String message) {
        try {
            sysLoginInfoService.recordLoginInfo(username, status, message, getClientIp());
        } catch (Exception e) {
            log.error("记录登录日志失败", e);
        }
    }

    private String getClientIp() {
        try {
            ServletRequestAttributes attrs = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
            if (attrs != null) {
                HttpServletRequest request = attrs.getRequest();
                return IpUtils.getIpAddr(request);
            }
        } catch (Exception e) {
            log.debug("获取客户端IP失败: {}", e.getMessage());
        }
        return "127.0.0.1";
    }
}
