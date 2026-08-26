package com.mavenopen.admin.common.request;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

/**
 * 用户注册请求
 */
@Data
@Schema(name = "注册请求")
public class RegisterRequest {

    @Schema(description = "用户名")
    private String username;

    @Schema(description = "密码")
    private String password;

    @Schema(description = "确认密码")
    private String confirmPassword;

    @Schema(description = "邮箱")
    private String email;

    @Schema(description = "图形验证码")
    private String captcha;

    @Schema(description = "验证码UUID")
    private String captchaUuid;

    @Schema(description = "是否同意用户协议")
    private Boolean agreeAgreement;
}
