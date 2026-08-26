package com.mavenopen.admin.modules.system.entity;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.mybatisflex.annotation.Column;
import com.mybatisflex.annotation.Id;
import com.mybatisflex.annotation.KeyType;
import com.mybatisflex.annotation.Table;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;
import lombok.experimental.Accessors;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 定时任务执行日志
 */
@Data
@Accessors(chain = true)
@Table("sys_job_log")
@Schema(description = "定时任务日志")
public class SysJobLog implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id(keyType = KeyType.Auto)
    private Long id;

    @Column("job_name")
    private String jobName;

    @Column("job_group")
    private String jobGroup;

    @Column("invoke_target")
    private String invokeTarget;

    @Column("job_message")
    private String jobMessage;

    /** 0=成功 1=失败 */
    @Column("status")
    private String status;

    @Column("exception_info")
    private String exceptionInfo;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Column(value = "create_time", onInsertValue = "now()")
    private LocalDateTime createTime;
}
