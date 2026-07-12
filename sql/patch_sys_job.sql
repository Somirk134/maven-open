-- 定时任务：建表 + 菜单 + 角色权限 + 示例任务（已有库执行）

DROP TABLE IF EXISTS `sys_job_log`;
DROP TABLE IF EXISTS `sys_job`;

CREATE TABLE `sys_job` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) DEFAULT '3' COMMENT '计划执行错误策略（0默认 1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) DEFAULT '1' COMMENT '状态（0正常 1暂停）',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `update_by` bigint DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint DEFAULT 0 COMMENT '是否删除',
  `delete_time` datetime DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='定时任务调度表';

CREATE TABLE `sys_job_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `job_name` varchar(64) NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) DEFAULT NULL COMMENT '日志信息',
  `status` char(1) DEFAULT '0' COMMENT '执行状态（0成功 1失败）',
  `exception_info` varchar(2000) DEFAULT NULL COMMENT '异常信息',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_job_log_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='定时任务调度日志表';

-- 示例任务（默认暂停，可手动启用或立即执行）
INSERT INTO `sys_job` (`id`, `job_name`, `job_group`, `invoke_target`, `cron_expression`, `misfire_policy`, `concurrent`, `status`, `remark`, `create_by`)
VALUES (1, '系统默认（无参）', 'DEFAULT', 'marsTask.ryNoParams', '0/30 * * * * ?', '3', '1', '1', '有参示例：marsTask.ryParams(\'hello\')', 1);

-- 菜单：系统管理下 - 定时任务
INSERT INTO `sys_menu` VALUES (110, 1, '定时任务', 'JOB_MANAGE', 'C', 'manage_job', '/manage/job', 'view.manage_job', NULL, NULL, 1, 0, '', 1, 1, 'system:job:list', 'mdi:clock-outline', 8, 1, '定时任务菜单', NOW(), NOW(), 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (1100, 110, '任务查询', 'JOB_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:job:query', '', 1, 1, NULL, NOW(), NOW(), 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1101, 110, '任务新增', 'JOB_ADD', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:job:add', '', 2, 1, NULL, NOW(), NOW(), 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1102, 110, '任务修改', 'JOB_EDIT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:job:edit', '', 3, 1, NULL, NOW(), NOW(), 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1103, 110, '任务删除', 'JOB_REMOVE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:job:remove', '', 4, 1, NULL, NOW(), NOW(), 1, NULL, 0, NULL);

INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `create_time`, `create_by`) VALUES (1, 110, NOW(), 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `create_time`, `create_by`) VALUES (1, 1100, NOW(), 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `create_time`, `create_by`) VALUES (1, 1101, NOW(), 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `create_time`, `create_by`) VALUES (1, 1102, NOW(), 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `create_time`, `create_by`) VALUES (1, 1103, NOW(), 1);
