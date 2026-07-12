package com.mars.admin.modules.system.service;

import com.mars.admin.modules.base.service.BaseService;
import com.mars.admin.modules.system.entity.SysJobLog;
import com.mybatisflex.core.paginate.Page;

/**
 * 定时任务日志 Service
 */
public interface ISysJobLogService extends BaseService<SysJobLog> {

    Page<SysJobLog> selectJobLogPage(Page<SysJobLog> page, SysJobLog jobLog);

    void addJobLog(SysJobLog jobLog);

    boolean cleanJobLog();
}
