package com.mavenopen.admin.modules.system.service;

import com.mavenopen.admin.modules.base.service.BaseService;
import com.mavenopen.admin.modules.system.dto.ApiLogStatsVO;
import com.mavenopen.admin.modules.system.entity.SysApiLog;
import com.mybatisflex.core.paginate.Page;

import java.util.List;

/**
 * 接口日志 Service
 */
public interface ISysApiLogService extends BaseService<SysApiLog> {

    Page<SysApiLog> selectApiLogPage(Page<SysApiLog> page, SysApiLog apiLog);

    boolean insertApiLog(SysApiLog apiLog);

    boolean cleanApiLog();

    List<SysApiLog> exportApiLog(SysApiLog apiLog);

    /** 近 N 小时统计 */
    ApiLogStatsVO getStats(int hours);
}
