package com.mavenopen.admin.modules.system.controller;

import com.mavenopen.admin.framework.common.Result;
import com.mavenopen.admin.framework.common.annotation.OperationLog;
import com.mavenopen.admin.framework.common.annotation.PermissionModule;
import com.mavenopen.admin.framework.enums.BusinessType;
import com.mavenopen.admin.modules.system.dto.SysSettingDTO;
import com.mavenopen.admin.modules.system.service.ISysSettingService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

/**
 * 系统配置（站点/注册/登录/密码/邮件/短信/文件/推送/第三方/支付/安全/小程序/公众号）
 */
@RestController
@RequestMapping("/system/setting")
@Tag(name = "系统配置", description = "完整系统配置")
@PermissionModule("system:sysSetting")
@RequiredArgsConstructor
public class SysSettingController {

    private final ISysSettingService settingService;

    @GetMapping
    @Operation(summary = "获取全部系统配置")
    public Result<SysSettingDTO> getAll() {
        return Result.success(settingService.getAll());
    }

    @GetMapping("/public")
    @Operation(summary = "获取公开系统配置")
    public Result<Map<String, Object>> getPublic() {
        return Result.success(settingService.getPublic());
    }

    @PutMapping
    @Operation(summary = "保存全部系统配置")
    @OperationLog(title = "系统配置", businessType = BusinessType.UPDATE, description = "保存系统配置")
    public Result<Void> saveAll(@RequestBody SysSettingDTO setting) {
        settingService.saveAll(setting);
        return Result.success();
    }

    @PutMapping("/{group}")
    @Operation(summary = "按分组保存配置")
    @OperationLog(title = "系统配置", businessType = BusinessType.UPDATE, description = "保存配置分组：#{#group}")
    public Result<Void> saveGroup(@PathVariable String group, @RequestBody Map<String, String> values) {
        settingService.saveGroup(group, values);
        return Result.success();
    }
}
