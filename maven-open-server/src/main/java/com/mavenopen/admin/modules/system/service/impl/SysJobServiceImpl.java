package com.mavenopen.admin.modules.system.service.impl;

import com.mavenopen.admin.framework.quartz.constant.ScheduleConstants;
import com.mavenopen.admin.framework.quartz.util.JobInvokeUtil;
import com.mavenopen.admin.framework.quartz.util.ScheduleUtils;
import com.mavenopen.admin.modules.base.service.impl.BaseServiceImpl;
import com.mavenopen.admin.modules.system.entity.SysJob;
import com.mavenopen.admin.modules.system.service.ISysJobService;
import com.mybatisflex.core.paginate.Page;
import com.mybatisflex.core.query.QueryWrapper;
import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.quartz.JobDataMap;
import org.quartz.JobKey;
import org.quartz.Scheduler;
import org.quartz.SchedulerException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.List;

import static com.mavenopen.admin.modules.system.entity.table.SysJobTableDef.SYS_JOB;

/**
 * 定时任务 Service 实现
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class SysJobServiceImpl extends BaseServiceImpl<SysJob> implements ISysJobService {

    private final Scheduler scheduler;

    @PostConstruct
    @Override
    public void init() throws SchedulerException {
        scheduler.clear();
        List<SysJob> jobList = this.list();
        for (SysJob job : jobList) {
            ScheduleUtils.createScheduleJob(scheduler, job);
        }
        log.info("定时任务初始化完成，共加载 {} 个任务", jobList.size());
    }

    @Override
    public Page<SysJob> selectJobPage(Page<SysJob> page, SysJob job) {
        QueryWrapper query = QueryWrapper.create().from(SYS_JOB);
        if (StringUtils.hasText(job.getJobName())) {
            query.and(SYS_JOB.JOB_NAME.like(job.getJobName()));
        }
        if (StringUtils.hasText(job.getJobGroup())) {
            query.and(SYS_JOB.JOB_GROUP.eq(job.getJobGroup()));
        }
        if (StringUtils.hasText(job.getStatus())) {
            query.and(SYS_JOB.STATUS.eq(job.getStatus()));
        }
        if (StringUtils.hasText(job.getInvokeTarget())) {
            query.and(SYS_JOB.INVOKE_TARGET.like(job.getInvokeTarget()));
        }
        query.orderBy(SYS_JOB.ID.desc());
        return this.page(page, query);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean insertJob(SysJob job) throws SchedulerException {
        if (!JobInvokeUtil.isValidCron(job.getCronExpression())) {
            throw new IllegalArgumentException("Cron表达式不正确");
        }
        job.setStatus(ScheduleConstants.STATUS_PAUSE);
        boolean success = this.save(job);
        if (success) {
            ScheduleUtils.createScheduleJob(scheduler, job);
        }
        return success;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateJob(SysJob job) throws SchedulerException {
        if (!JobInvokeUtil.isValidCron(job.getCronExpression())) {
            throw new IllegalArgumentException("Cron表达式不正确");
        }
        SysJob properties = this.getById(job.getId());
        boolean success = this.updateById(job);
        if (success) {
            updateSchedulerJob(job, properties.getJobGroup());
        }
        return success;
    }

    private void updateSchedulerJob(SysJob job, String jobGroup) throws SchedulerException {
        Long jobId = job.getId();
        JobKey jobKey = ScheduleUtils.getJobKey(jobId, jobGroup);
        if (scheduler.checkExists(jobKey)) {
            scheduler.deleteJob(jobKey);
        }
        ScheduleUtils.createScheduleJob(scheduler, job);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteJobByIds(Long[] jobIds) throws SchedulerException {
        for (Long jobId : jobIds) {
            SysJob job = this.getById(jobId);
            if (job == null) {
                continue;
            }
            this.removeById(jobId);
            scheduler.deleteJob(ScheduleUtils.getJobKey(jobId, job.getJobGroup()));
        }
        return true;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean changeStatus(SysJob job) throws SchedulerException {
        String status = job.getStatus();
        SysJob dbJob = this.getById(job.getId());
        if (dbJob == null) {
            return false;
        }
        dbJob.setStatus(status);
        boolean success = this.updateById(dbJob);
        if (!success) {
            return false;
        }
        if (ScheduleConstants.STATUS_NORMAL.equals(status)) {
            scheduler.resumeJob(ScheduleUtils.getJobKey(dbJob.getId(), dbJob.getJobGroup()));
        } else if (ScheduleConstants.STATUS_PAUSE.equals(status)) {
            scheduler.pauseJob(ScheduleUtils.getJobKey(dbJob.getId(), dbJob.getJobGroup()));
        }
        return true;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean run(SysJob job) throws SchedulerException {
        SysJob dbJob = this.getById(job.getId());
        if (dbJob == null) {
            return false;
        }
        JobDataMap dataMap = new JobDataMap();
        dataMap.put(ScheduleConstants.TASK_PROPERTIES, dbJob);
        JobKey jobKey = ScheduleUtils.getJobKey(dbJob.getId(), dbJob.getJobGroup());
        if (scheduler.checkExists(jobKey)) {
            scheduler.triggerJob(jobKey, dataMap);
            return true;
        }
        return false;
    }
}
