package com.mavenopen.admin.modules.system.entity;

import com.mavenopen.admin.framework.listener.EntityChangeListener;
import com.mavenopen.admin.modules.base.entity.BaseEntity;
import com.mybatisflex.annotation.Column;
import com.mybatisflex.annotation.Id;
import com.mybatisflex.annotation.KeyType;
import com.mybatisflex.annotation.Table;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.experimental.Accessors;

/**
 * 定时任务调度
 */
@Data
@EqualsAndHashCode(callSuper = true)
@Accessors(chain = true)
@Table(value = "sys_job", onInsert = EntityChangeListener.class, onUpdate = EntityChangeListener.class)
@Schema(description = "定时任务")
public class SysJob extends BaseEntity {

    private static final long serialVersionUID = 1L;

    @Id(keyType = KeyType.Auto)
    @Schema(description = "任务ID")
    private Long id;

    @Column("job_name")
    @Schema(description = "任务名称")
    private String jobName;

    @Column("job_group")
    @Schema(description = "任务组名")
    private String jobGroup;

    @Column("invoke_target")
    @Schema(description = "调用目标字符串，如 mavenOpenTask.ryNoParams")
    private String invokeTarget;

    @Column("cron_expression")
    @Schema(description = "cron 执行表达式")
    private String cronExpression;

    /** 0=默认 1=立即触发执行 2=触发一次执行 3=不触发立即执行 */
    @Column("misfire_policy")
    @Schema(description = "计划执行错误策略")
    private String misfirePolicy;

    /** 0=允许 1=禁止 */
    @Column("concurrent")
    @Schema(description = "是否并发执行")
    private String concurrent;

    /** 0=正常 1=暂停 */
    @Column("status")
    @Schema(description = "状态")
    private String status;

    @Column("remark")
    @Schema(description = "备注")
    private String remark;
}
