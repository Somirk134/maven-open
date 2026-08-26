package com.mavenopen.admin.modules.auth;

import cn.dev33.satoken.annotation.SaCheckPermission;
import cn.dev33.satoken.stp.StpUtil;
import com.mavenopen.admin.framework.common.Result;
import com.mavenopen.admin.common.request.RegisterRequest;
import com.mavenopen.admin.framework.service.AuthRegisterService;
import com.mavenopen.admin.framework.service.LoginCaptchaService;
import com.mavenopen.admin.framework.util.LoginIdUtils;
import com.mavenopen.admin.common.request.LoginRequest;
import com.mavenopen.admin.common.request.UpdateProfileRequest;
import com.mavenopen.admin.common.request.ChangePasswordRequest;
import com.mavenopen.admin.common.response.LoginResponse;
import com.mavenopen.admin.framework.enums.BusinessType;
import com.mavenopen.admin.modules.system.entity.SysUser;
import com.mavenopen.admin.modules.system.service.IAuthService;
import com.mavenopen.admin.modules.system.service.ISysSettingService;
import com.mavenopen.admin.modules.system.service.ISysUserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Base64;
import java.util.HashMap;
import java.util.Map;
import java.util.Random;
import javax.imageio.ImageIO;

/**
 * 认证控制器
 *
 * @author Maven Open
 * @version 1.0
 * @date 2026-06-05
 */
@Slf4j
@Tag(name = "用户认证", description = "用户登录、登出等认证相关操作")
@RestController
@RequestMapping("/auth")
public class AuthController {

    @Autowired
    private IAuthService authService;

    @Autowired
    private ISysUserService sysUserService;

    @Autowired
    private ISysSettingService settingService;

    @Autowired
    private LoginCaptchaService loginCaptchaService;

    @Autowired
    private AuthRegisterService authRegisterService;

    /**
     * 多端统一登录
     */
    @Operation(summary = "多端统一登录", description = "支持PC、小程序、APP多端登录")
    @PostMapping("/login")
    public Result<LoginResponse> login(@Parameter(description = "登录请求", required = true)
                                       @Validated @RequestBody LoginRequest loginRequest) {
        LoginResponse response = authService.login(loginRequest);
        return Result.success("登录成功", response);
    }




    /**
     * 用户登出
     */
    @Operation(summary = "用户登出", description = "用户退出登录接口")
    @PostMapping("/logout")
    public Result<String> logout() {
        authService.logout();
        return Result.success("登出成功");
    }

    /**
     * 获取当前登录用户信息
     */
    @Operation(summary = "获取当前用户信息", description = "获取当前登录用户的详细信息")
    @GetMapping("/userinfo")
    public Result<SysUser> getUserInfo() {
        SysUser currentUser = authService.getCurrentUser();
        return Result.success("获取用户信息成功", currentUser);
    }

    /**
     * 检查登录状态
     */
    @Operation(summary = "检查登录状态", description = "检查当前用户是否已登录")
    @GetMapping("/check")
    public Result<Map<String, Object>> checkLogin() {
        Map<String, Object> data = new HashMap<>();
        data.put("isLogin", StpUtil.isLogin());

        if (StpUtil.isLogin()) {
            data.put("loginId", StpUtil.getLoginId());
            data.put("tokenTimeout", StpUtil.getTokenTimeout());
        }

        return Result.success("检查登录状态成功", data);
    }

    /**
     * 获取 Token 信息
     */
    @Operation(summary = "获取Token信息", description = "获取当前用户的Token详细信息")
    @GetMapping("/tokenInfo")
    public Result<Map<String, Object>> getTokenInfo() {
        if (!StpUtil.isLogin()) {
            return Result.error("用户未登录");
        }

        Map<String, Object> data = new HashMap<>();
        data.put("tokenName", StpUtil.getTokenName());
        data.put("isLogin", StpUtil.isLogin());
        data.put("loginId", StpUtil.getLoginId());
        data.put("loginType", StpUtil.getLoginType());
        data.put("tokenTimeout", StpUtil.getTokenTimeout());
        data.put("sessionTimeout", StpUtil.getSessionTimeout());
        data.put("tokenSessionTimeout", StpUtil.getTokenSessionTimeout());
        data.put("tokenActiveTimeout", StpUtil.getTokenActiveTimeout());

        return Result.success("获取Token信息成功", data);
    }

    /**
     * 生成图形验证码（JSON：uuid + base64 图片）
     */
    @Operation(summary = "生成验证码", description = "生成图形验证码，返回 uuid 与 base64 图片")
    @GetMapping("/captcha")
    public Result<Map<String, String>> captcha() {
        if (!settingService.isLoginCaptchaEnabled() && !settingService.isRegisterCaptchaEnabled()) {
            return Result.error("当前未开启验证码");
        }
        try {
            String code = generateCaptcha();
            String uuid = loginCaptchaService.create(code);
            BufferedImage image = createCaptchaImage(code);
            String base64 = imageToBase64(image);

            Map<String, String> data = new HashMap<>();
            data.put("uuid", uuid);
            data.put("img", "data:image/png;base64," + base64);
            return Result.success("获取验证码成功", data);
        } catch (IOException e) {
            return Result.error("生成验证码失败");
        } catch (Exception e) {
            log.error("生成验证码失败", e);
            return Result.error("验证码服务不可用，请确认 Redis 已启动");
        }
    }

    /**
     * 登录页公开配置（验证码开关、记住我等）
     */
    @Operation(summary = "登录页配置", description = "登录页动态配置，无需登录")
    @GetMapping("/login-config")
    public Result<Map<String, Object>> loginConfig() {
        Map<String, Object> data = new HashMap<>();
        data.put("captchaEnabled", settingService.isLoginCaptchaEnabled());
        data.put("captchaType", "image");
        data.put("rememberMeEnabled", settingService.isLoginRememberMeEnabled());
        data.put("registerEnabled", settingService.isRegisterEnabled());
        return Result.success(data);
    }

    /**
     * 注册页配置
     */
    @Operation(summary = "注册页配置", description = "注册页动态配置，无需登录")
    @GetMapping("/register-config")
    public Result<Map<String, Object>> registerConfig() {
        return Result.success(authRegisterService.getRegisterConfig());
    }

    /**
     * 用户注册
     */
    @Operation(summary = "用户注册", description = "开放注册时创建系统用户")
    @PostMapping("/register")
    public Result<Map<String, Object>> register(@Validated @RequestBody RegisterRequest request) {
        Map<String, Object> data = authRegisterService.register(request);
        return Result.success(String.valueOf(data.get("message")), data);
    }

    /**
     * 刷新Token
     */
    @Operation(summary = "刷新Token", description = "刷新当前用户的Token")
    @PostMapping("/refresh")
    public Result<Map<String, Object>> refreshToken() {
        if (!StpUtil.isLogin()) {
            return Result.error("用户未登录");
        }

        // 刷新Token
        StpUtil.renewTimeout(StpUtil.getTokenTimeout());

        Map<String, Object> data = new HashMap<>();
        data.put("token", StpUtil.getTokenValue());
        data.put("refreshToken", StpUtil.getTokenValue());
        data.put("tokenTimeout", StpUtil.getTokenTimeout());

        return Result.success("Token刷新成功", data);
    }

    /**
     * 踢出用户
     */
    @Operation(summary = "踢出用户", description = "强制指定用户下线")
    @PostMapping("/kickout/{userId}")
    @SaCheckPermission("system:user:edit")
    public Result<String> kickout(@Parameter(description = "用户ID") @PathVariable Long userId) {
        if (!StpUtil.isLogin()) {
            return Result.error("用户未登录");
        }

        StpUtil.kickout(LoginIdUtils.sysUser(userId));

        return Result.success("用户已被踢出");
    }

    /**
     * 生成随机验证码
     */
    private String generateCaptcha() {
        String chars = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
        Random random = new Random();
        StringBuilder captcha = new StringBuilder();
        for (int i = 0; i < 4; i++) {
            captcha.append(chars.charAt(random.nextInt(chars.length())));
        }
        return captcha.toString();
    }

    /**
     * 创建验证码图片
     */
    private BufferedImage createCaptchaImage(String captcha) {
        int width = 120;
        int height = 40;
        BufferedImage image = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = image.createGraphics();

        // 设置背景色
        g.setColor(Color.WHITE);
        g.fillRect(0, 0, width, height);

        // 设置字体
        g.setFont(new Font("Arial", Font.BOLD, 20));

        // 生成随机颜色并绘制验证码
        Random random = new Random();
        for (int i = 0; i < captcha.length(); i++) {
            g.setColor(new Color(random.nextInt(256), random.nextInt(256), random.nextInt(256)));
            g.drawString(String.valueOf(captcha.charAt(i)), 20 + i * 25, 25);
        }

        // 添加干扰线
        for (int i = 0; i < 5; i++) {
            g.setColor(new Color(random.nextInt(256), random.nextInt(256), random.nextInt(256)));
            g.drawLine(random.nextInt(width), random.nextInt(height),
                      random.nextInt(width), random.nextInt(height));
        }

        g.dispose();
        return image;
    }

    private String imageToBase64(BufferedImage image) throws IOException {
        ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
        ImageIO.write(image, "png", outputStream);
        return Base64.getEncoder().encodeToString(outputStream.toByteArray());
    }

    /**
     * 更新个人信息
     */
    @Operation(summary = "更新个人信息", description = "当前用户更新自己的个人信息")
    @PutMapping("/updateProfile")
    public Result<String> updateProfile(@Parameter(description = "个人信息更新请求", required = true)
                                        @Validated @RequestBody UpdateProfileRequest request) {
        if (!StpUtil.isLogin()) {
            return Result.error("用户未登录");
        }

        // 获取当前用户ID
        Long currentUserId = LoginIdUtils.parseSysUserId(StpUtil.getLoginId());
        if (currentUserId == null) {
            return Result.error("非后台用户，无权操作");
        }

        // 构建更新的用户信息
        SysUser updateUser = new SysUser();
        updateUser.setId(currentUserId);
        updateUser.setNickname(request.getNickname());
        updateUser.setRealName(request.getRealName());
        updateUser.setEmail(request.getEmail());
        updateUser.setPhone(request.getPhone());
        updateUser.setGender(request.getGender());
        updateUser.setAvatar(request.getAvatar());
        updateUser.setBirthday(request.getBirthday());
        updateUser.setRemark(request.getRemark());

        boolean success = sysUserService.updatePersonalInfo(updateUser);

        if (success) {
            return Result.success("个人信息更新成功");
        } else {
            return Result.error("个人信息更新失败");
        }
    }

    /**
     * 修改密码
     */
    @Operation(summary = "修改密码", description = "当前用户修改自己的密码")
    @PostMapping("/changePassword")
    public Result<String> changePassword(@Parameter(description = "修改密码请求", required = true)
                                         @Validated @RequestBody ChangePasswordRequest request) {
        if (!StpUtil.isLogin()) {
            return Result.error("用户未登录");
        }

        // 获取当前用户ID
        Long currentUserId = LoginIdUtils.parseSysUserId(StpUtil.getLoginId());
        if (currentUserId == null) {
            return Result.error("非后台用户，无权操作");
        }

        boolean success = authService.changePassword(currentUserId, request.getOldPassword(), request.getNewPassword());

        if (success) {
            return Result.success("密码修改成功");
        } else {
            return Result.error("密码修改失败，请检查原密码是否正确");
        }
    }

    /**
     * 发送验证码
     */
    @Operation(summary = "发送验证码", description = "发送短信验证码到手机号")
    @PostMapping("/sendCaptcha")
    public Result<String> sendCaptcha(@Parameter(description = "手机号", required = true)
                                      @RequestParam String mobile) {
        boolean success = authService.sendCaptcha(mobile);

        if (success) {
            return Result.success("验证码发送成功");
        } else {
            return Result.error("验证码发送失败");
        }
    }
}
