package com.mavenopen.admin.modules.system.controller;

import com.mavenopen.admin.framework.common.Result;
import com.mavenopen.admin.framework.common.annotation.OperationLog;
import com.mavenopen.admin.framework.common.annotation.PermissionModule;
import com.mavenopen.admin.framework.enums.BusinessType;
import com.mavenopen.admin.modules.system.entity.SysJobLog;
import com.mavenopen.admin.modules.system.service.ISysJobLogService;
import com.mybatisflex.core.paginate.Page;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 定时任务日志 Controller
 */
@RestController
@RequestMapping("/system/jobLog")
@Tag(name = "定时任务日志", description = "定时任务执行日志")
@PermissionModule("system:job")
@RequiredArgsConstructor
public class SysJobLogController {

    private final ISysJobLogService jobLogService;

    @GetMapping("/pageList")
    @Operation(summary = "分页查询任务日志")
    public Result<Page<SysJobLog>> pageList(
            @RequestParam(defaultValue = "1") Integer current,
            @RequestParam(defaultValue = "10") Integer size,
            SysJobLog jobLog) {
        return Result.success(jobLogService.selectJobLogPage(Page.of(current, size), jobLog));
    }

    @GetMapping("/{id}")
    @Operation(summary = "查询任务日志详情")
    public Result<SysJobLog> getById(@PathVariable Long id) {
        return Result.success(jobLogService.getById(id));
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "删除任务日志")
    @OperationLog(title = "定时任务日志", businessType = BusinessType.DELETE, description = "删除任务日志")
    public Result<Boolean> deleteById(@PathVariable Long id) {
        return Result.of(jobLogService.removeById(id), "删除成功", "删除失败");
    }

    @DeleteMapping("/batch")
    @Operation(summary = "批量删除任务日志")
    @OperationLog(title = "定时任务日志", businessType = BusinessType.DELETE, description = "批量删除任务日志")
    public Result<Boolean> deleteBatch(@RequestBody List<Long> ids) {
        if (ids == null || ids.isEmpty()) {
            return Result.error("ID列表不能为空");
        }
        return Result.of(jobLogService.removeByIds(ids), "批量删除成功", "批量删除失败");
    }

    @DeleteMapping("/clean")
    @Operation(summary = "清空任务日志")
    @OperationLog(title = "定时任务日志", businessType = BusinessType.CLEAN, description = "清空任务日志")
    public Result<Void> clean() {
        return jobLogService.cleanJobLog() ? Result.success() : Result.error("清空失败");
    }
}
