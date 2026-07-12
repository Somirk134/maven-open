-- 系统配置：菜单迁移 + 配置种子 + COS 存储 + 隐藏旧「存储配置」

-- 1) 扩展 config_value 长度（logo/密钥等）
ALTER TABLE `sys_config` MODIFY COLUMN `config_value` varchar(2000) NOT NULL COMMENT '参数键值';

-- 2) 系统配置种子
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '站点名称', 'sys.site.name', 'MarsAdmin', 'Y', '系统配置-站点', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.site.name' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '站点Logo', 'sys.site.logo', '', 'Y', '系统配置-站点', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.site.logo' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '版权信息', 'sys.site.copyright', 'Copyright © MarsAdmin', 'Y', '系统配置-站点', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.site.copyright' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '水印开关', 'sys.watermark.enabled', '0', 'Y', '系统配置-水印', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.watermark.enabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '水印文字', 'sys.watermark.text', 'MarsAdmin', 'Y', '系统配置-水印', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.watermark.text' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '签名校验开关', 'sys.security.signEnabled', '0', 'Y', '系统配置-安全', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.security.signEnabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '签名密钥', 'sys.security.signSecret', 'mars-sign-secret', 'Y', '系统配置-安全', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.security.signSecret' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '签名有效期秒', 'sys.security.signExpireSeconds', '300', 'Y', '系统配置-安全', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.security.signExpireSeconds' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '响应加密开关', 'sys.security.encryptEnabled', '0', 'Y', '系统配置-安全', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.security.encryptEnabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT 'SM4密钥', 'sys.security.sm4Key', '0123456789abcdeF', 'Y', '系统配置-安全(16位)', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.security.sm4Key' AND `is_deleted` = 0);

-- 3) 腾讯云 COS 存储配置
INSERT INTO `sys_oss_config` (`config_key`, `access_key`, `secret_key`, `bucket_name`, `prefix`, `endpoint`, `domain`, `is_https`, `region`, `access_policy`, `status`, `remark`, `create_by`)
SELECT 'cos', '', '', '', 'upload', '', '', 1, 'ap-guangzhou', 1, 0, '腾讯云COS', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_oss_config` WHERE `config_key` = 'cos' AND `is_deleted` = 0);

-- 4) 隐藏「文件管理-存储配置」菜单入口（保留 status=1，避免权限标识失效）
UPDATE `sys_menu` SET `visible` = 0, `status` = 1, `update_time` = NOW() WHERE `id` = 303;
UPDATE `sys_menu` SET `visible` = 0, `status` = 1, `parent_id` = 111, `update_time` = NOW() WHERE `id` IN (30301, 30302, 30303, 30304, 30305);

-- 5) 新增「系统配置」菜单（系统管理下）
INSERT INTO `sys_menu` VALUES (111, 1, '系统配置', 'SYS_SETTING', 'C', 'manage_sys-setting', '/manage/sys-setting', 'view.manage_sys-setting', NULL, NULL, 1, 0, '', 1, 1, 'system:sysSetting:list', 'carbon:settings-adjust', 9, 1, '系统配置（站点/水印/安全/文件）', NOW(), NOW(), 1, 1, 0, NULL)
ON DUPLICATE KEY UPDATE `menu_name` = VALUES(`menu_name`), `route_name` = VALUES(`route_name`), `route_path` = VALUES(`route_path`), `component` = VALUES(`component`), `perms` = VALUES(`perms`), `visible` = 1, `status` = 1, `is_deleted` = 0;

INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `create_time`, `create_by`)
SELECT 1, 111, NOW(), 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_role_menu` WHERE `role_id` = 1 AND `menu_id` = 111);
