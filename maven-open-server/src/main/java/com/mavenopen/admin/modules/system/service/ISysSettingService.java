package com.mavenopen.admin.modules.system.service;

import com.mavenopen.admin.modules.system.dto.SysSettingDTO;

import java.util.Map;

/**
 * 系统配置（完整分组）Service
 */
public interface ISysSettingService {

    SysSettingDTO getAll();

    /** 公开配置（站点+水印，不含密钥） */
    Map<String, Object> getPublic();

    void saveAll(SysSettingDTO setting);

    void saveGroup(String group, Map<String, String> values);

    String getValue(String key);

    boolean isSignEnabled();

    boolean isEncryptEnabled();

    String getSignSecret();

    int getSignExpireSeconds();

    String getSm4Key();

    boolean isLoginCaptchaEnabled();

    boolean isLoginRememberMeEnabled();

    boolean isLoginSingleDevice();

    int getLoginMaxRetry();

    int getLoginLockMinutes();

    boolean isRegisterEnabled();

    boolean isRegisterCaptchaEnabled();

    boolean isRegisterNeedEmail();
}
