-- 紧急修复：关闭接口签名校验（避免管理端被 401 锁死）
UPDATE `sys_config`
SET `config_value` = '0', `update_time` = NOW()
WHERE `config_key` = 'sys.security.signEnabled';

UPDATE `sys_config`
SET `config_value` = '0', `update_time` = NOW()
WHERE `config_key` = 'sys.security.encryptEnabled';
