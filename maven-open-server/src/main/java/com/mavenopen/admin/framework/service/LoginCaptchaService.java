package com.mavenopen.admin.framework.service;

import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.Map;
import java.util.UUID;
import java.util.concurrent.TimeUnit;

/**
 * 登录图形验证码（Redis 存储，适配前后端分离）
 */
@Service
@RequiredArgsConstructor
public class LoginCaptchaService {

    private static final String CAPTCHA_KEY_PREFIX = "sys:login:captcha:";
    private static final long CAPTCHA_TTL_MINUTES = 5;

    private final StringRedisTemplate stringRedisTemplate;

    public String create(String code) {
        String uuid = UUID.randomUUID().toString().replace("-", "");
        stringRedisTemplate.opsForValue().set(
                CAPTCHA_KEY_PREFIX + uuid,
                code.toLowerCase(),
                CAPTCHA_TTL_MINUTES,
                TimeUnit.MINUTES
        );
        return uuid;
    }

    public boolean validate(String uuid, String input) {
        if (!StringUtils.hasText(uuid) || !StringUtils.hasText(input)) {
            return false;
        }
        String key = CAPTCHA_KEY_PREFIX + uuid;
        String stored = stringRedisTemplate.opsForValue().get(key);
        if (!StringUtils.hasText(stored)) {
            return false;
        }
        stringRedisTemplate.delete(key);
        return stored.equalsIgnoreCase(input.trim());
    }
}
