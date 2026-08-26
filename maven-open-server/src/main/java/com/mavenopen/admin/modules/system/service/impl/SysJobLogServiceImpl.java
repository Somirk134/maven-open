package com.mavenopen.admin.modules.system.service.impl;

import com.mavenopen.admin.modules.base.service.impl.BaseServiceImpl;
import com.mavenopen.admin.modules.system.entity.SysJobLog;
import com.mavenopen.admin.modules.system.mapper.SysJobLogMapper;
import com.mavenopen.admin.modules.system.service.ISysJobLogService;
import com.mybatisflex.core.paginate.Page;
import com.mybatisflex.core.query.QueryWrapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import static com.mavenopen.admin.modules.system.entity.table.SysJobLogTableDef.SYS_JOB_LOG;

/**
 * 定时任务日志 Service 实现
 */
@Service
@RequiredArgsConstructor
public class SysJobLogServiceImpl extends BaseServiceImpl<SysJobLog> implements ISysJobLogService {

    private final SysJobLogMapper jobLogMapper;

    @Override
    public Page<SysJobLog> selectJobLogPage(Page<SysJobLog> page, SysJobLog jobLog) {
        QueryWrapper query = QueryWrapper.create().from(SYS_JOB_LOG);
        if (StringUtils.hasText(jobLog.getJobName())) {
            query.and(SYS_JOB_LOG.JOB_NAME.like(jobLog.getJobName()));
        }
        if (StringUtils.hasText(jobLog.getJobGroup())) {
            query.and(SYS_JOB_LOG.JOB_GROUP.eq(jobLog.getJobGroup()));
        }
        if (StringUtils.hasText(jobLog.getStatus())) {
            query.and(SYS_JOB_LOG.STATUS.eq(jobLog.getStatus()));
        }
        if (StringUtils.hasText(jobLog.getInvokeTarget())) {
            query.and(SYS_JOB_LOG.INVOKE_TARGET.like(jobLog.getInvokeTarget()));
        }
        query.orderBy(SYS_JOB_LOG.CREATE_TIME.desc());
        return this.page(page, query);
    }

    @Override
    public void addJobLog(SysJobLog jobLog) {
        this.save(jobLog);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean cleanJobLog() {
        return jobLogMapper.cleanJobLog() >= 0;
    }
}
