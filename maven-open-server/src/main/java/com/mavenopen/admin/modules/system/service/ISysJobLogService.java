package com.mavenopen.admin.modules.system.service;

import com.mavenopen.admin.modules.base.service.BaseService;
import com.mavenopen.admin.modules.system.entity.SysJobLog;
import com.mybatisflex.core.paginate.Page;

/**
 * 定时任务日志 Service
 */
public interface ISysJobLogService extends BaseService<SysJobLog> {

    Page<SysJobLog> selectJobLogPage(Page<SysJobLog> page, SysJobLog jobLog);

    void addJobLog(SysJobLog jobLog);

    boolean cleanJobLog();
}
