package com.mavenopen.admin.framework.quartz.execution;

import com.mavenopen.admin.framework.quartz.util.JobInvokeUtil;
import com.mavenopen.admin.modules.system.entity.SysJob;
import org.quartz.JobExecutionContext;

/**
 * 允许并发执行的定时任务
 */
public class QuartzJobExecution extends AbstractQuartzJob {

    @Override
    protected void doExecute(JobExecutionContext context, SysJob sysJob) throws Exception {
        JobInvokeUtil.invokeMethod(sysJob);
    }
}
