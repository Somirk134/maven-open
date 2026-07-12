-- 系统配置完整种子（站点/水印/注册/登录/密码/邮件/短信/推送/第三方/支付/安全/小程序/公众号）
-- 在已有 patch_sys_setting.sql 之后执行

ALTER TABLE `sys_config` MODIFY COLUMN `config_value` varchar(4000) NOT NULL COMMENT '参数键值';

-- ========== 站点扩展 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '站点描述', 'sys.site.description', '现代化企业级管理系统', 'Y', '系统配置-站点', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.site.description' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT 'ICP备案号', 'sys.site.icp', '', 'Y', '系统配置-站点', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.site.icp' AND `is_deleted` = 0);

UPDATE `sys_config` SET `config_value` = 'Mars-Admin', `update_time` = NOW()
WHERE `config_key` = 'sys.site.name' AND `is_deleted` = 0 AND (`config_value` = 'MarsAdmin' OR `config_value` = '');

UPDATE `sys_config` SET `config_value` = '版权所有 © 成都火星网络科技有限公司 2025-2030', `update_time` = NOW()
WHERE `config_key` = 'sys.site.copyright' AND `is_deleted` = 0 AND `config_value` = 'Copyright © MarsAdmin';

-- ========== 水印扩展 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '水印内容类型', 'sys.watermark.contentType', 'username', 'Y', '系统配置-水印', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.watermark.contentType' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '水印透明度', 'sys.watermark.opacity', '5', 'Y', '系统配置-水印', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.watermark.opacity' AND `is_deleted` = 0);

-- ========== 注册 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '开放注册', 'sys.register.enabled', '0', 'Y', '系统配置-注册', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.register.enabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '注册需验证码', 'sys.register.needCaptcha', '1', 'Y', '系统配置-注册', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.register.needCaptcha' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '注册需邮箱验证', 'sys.register.needEmail', '0', 'Y', '系统配置-注册', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.register.needEmail' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '注册默认角色', 'sys.register.defaultRole', 'user', 'Y', '系统配置-注册', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.register.defaultRole' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '用户协议', 'sys.register.agreement', '', 'Y', '系统配置-注册', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.register.agreement' AND `is_deleted` = 0);

-- ========== 登录 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '登录验证码', 'sys.login.captchaEnabled', '1', 'Y', '系统配置-登录', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.login.captchaEnabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '验证码类型', 'sys.login.captchaType', 'image', 'Y', '系统配置-登录', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.login.captchaType' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '最大失败次数', 'sys.login.maxRetry', '5', 'Y', '系统配置-登录', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.login.maxRetry' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '锁定分钟数', 'sys.login.lockMinutes', '10', 'Y', '系统配置-登录', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.login.lockMinutes' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '单点登录', 'sys.login.singleDevice', '0', 'Y', '系统配置-登录', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.login.singleDevice' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '记住我', 'sys.login.rememberMe', '1', 'Y', '系统配置-登录', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.login.rememberMe' AND `is_deleted` = 0);

-- ========== 密码 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '密码最小长度', 'sys.password.minLength', '6', 'Y', '系统配置-密码', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.password.minLength' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '密码最大长度', 'sys.password.maxLength', '20', 'Y', '系统配置-密码', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.password.maxLength' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '密码需大写', 'sys.password.requireUpper', '0', 'Y', '系统配置-密码', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.password.requireUpper' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '密码需小写', 'sys.password.requireLower', '0', 'Y', '系统配置-密码', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.password.requireLower' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '密码需数字', 'sys.password.requireDigit', '1', 'Y', '系统配置-密码', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.password.requireDigit' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '密码需特殊字符', 'sys.password.requireSpecial', '0', 'Y', '系统配置-密码', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.password.requireSpecial' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '密码过期天数', 'sys.password.expireDays', '0', 'Y', '系统配置-密码', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.password.expireDays' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '初始密码', 'sys.password.initPassword', '123456', 'Y', '系统配置-密码', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.password.initPassword' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '强制改密', 'sys.password.forceChange', '0', 'Y', '系统配置-密码', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.password.forceChange' AND `is_deleted` = 0);

-- ========== 邮件 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '启用邮件', 'sys.email.enabled', '0', 'Y', '系统配置-邮件', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.email.enabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT 'SMTP主机', 'sys.email.host', '', 'Y', '系统配置-邮件', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.email.host' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT 'SMTP端口', 'sys.email.port', '465', 'Y', '系统配置-邮件', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.email.port' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '邮件SSL', 'sys.email.ssl', '1', 'Y', '系统配置-邮件', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.email.ssl' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '发件账号', 'sys.email.username', '', 'Y', '系统配置-邮件', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.email.username' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '发件密码', 'sys.email.password', '', 'Y', '系统配置-邮件', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.email.password' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '发件人地址', 'sys.email.from', '', 'Y', '系统配置-邮件', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.email.from' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '发件人名称', 'sys.email.fromName', 'MarsAdmin', 'Y', '系统配置-邮件', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.email.fromName' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '注册邮件模板', 'sys.email.templateRegister', '欢迎注册 ${siteName}，您的账号：${username}', 'Y', '系统配置-邮件模板', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.email.templateRegister' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '重置密码模板', 'sys.email.templateResetPwd', '您正在重置密码，验证码：${code}，${expire}分钟内有效', 'Y', '系统配置-邮件模板', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.email.templateResetPwd' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '验证码邮件模板', 'sys.email.templateCaptcha', '您的验证码：${code}，${expire}分钟内有效，请勿泄露', 'Y', '系统配置-邮件模板', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.email.templateCaptcha' AND `is_deleted` = 0);

-- ========== 短信 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '启用短信', 'sys.sms.enabled', '0', 'Y', '系统配置-短信', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.sms.enabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '短信厂商', 'sys.sms.provider', 'aliyun', 'Y', '系统配置-短信', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.sms.provider' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '短信AccessKey', 'sys.sms.accessKey', '', 'Y', '系统配置-短信', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.sms.accessKey' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '短信SecretKey', 'sys.sms.secretKey', '', 'Y', '系统配置-短信', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.sms.secretKey' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '短信签名', 'sys.sms.signName', '', 'Y', '系统配置-短信', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.sms.signName' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '短信模板编码', 'sys.sms.templateCode', '', 'Y', '系统配置-短信', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.sms.templateCode' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '短信地域', 'sys.sms.region', 'cn-hangzhou', 'Y', '系统配置-短信', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.sms.region' AND `is_deleted` = 0);

-- ========== 推送 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '启用推送', 'sys.push.enabled', '0', 'Y', '系统配置-推送', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.push.enabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '推送厂商', 'sys.push.provider', '', 'Y', '系统配置-推送', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.push.provider' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '推送AppKey', 'sys.push.appKey', '', 'Y', '系统配置-推送', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.push.appKey' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '推送AppSecret', 'sys.push.appSecret', '', 'Y', '系统配置-推送', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.push.appSecret' AND `is_deleted` = 0);

-- ========== 第三方 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '微信登录开关', 'sys.oauth.wechatEnabled', '0', 'Y', '系统配置-第三方', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.oauth.wechatEnabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '微信AppId', 'sys.oauth.wechatAppId', '', 'Y', '系统配置-第三方', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.oauth.wechatAppId' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '微信AppSecret', 'sys.oauth.wechatAppSecret', '', 'Y', '系统配置-第三方', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.oauth.wechatAppSecret' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT 'QQ登录开关', 'sys.oauth.qqEnabled', '0', 'Y', '系统配置-第三方', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.oauth.qqEnabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT 'QQ AppId', 'sys.oauth.qqAppId', '', 'Y', '系统配置-第三方', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.oauth.qqAppId' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT 'QQ AppSecret', 'sys.oauth.qqAppSecret', '', 'Y', '系统配置-第三方', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.oauth.qqAppSecret' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT 'GitHub登录开关', 'sys.oauth.githubEnabled', '0', 'Y', '系统配置-第三方', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.oauth.githubEnabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT 'GitHub ClientId', 'sys.oauth.githubClientId', '', 'Y', '系统配置-第三方', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.oauth.githubClientId' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT 'GitHub ClientSecret', 'sys.oauth.githubClientSecret', '', 'Y', '系统配置-第三方', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.oauth.githubClientSecret' AND `is_deleted` = 0);

-- ========== 支付 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '微信支付开关', 'sys.pay.wechatEnabled', '0', 'Y', '系统配置-支付', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.pay.wechatEnabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '微信商户号', 'sys.pay.wechatMchId', '', 'Y', '系统配置-支付', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.pay.wechatMchId' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '微信API密钥', 'sys.pay.wechatApiKey', '', 'Y', '系统配置-支付', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.pay.wechatApiKey' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '微信回调地址', 'sys.pay.wechatNotifyUrl', '', 'Y', '系统配置-支付', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.pay.wechatNotifyUrl' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '支付宝开关', 'sys.pay.alipayEnabled', '0', 'Y', '系统配置-支付', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.pay.alipayEnabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '支付宝AppId', 'sys.pay.alipayAppId', '', 'Y', '系统配置-支付', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.pay.alipayAppId' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '支付宝私钥', 'sys.pay.alipayPrivateKey', '', 'Y', '系统配置-支付', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.pay.alipayPrivateKey' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '支付宝公钥', 'sys.pay.alipayPublicKey', '', 'Y', '系统配置-支付', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.pay.alipayPublicKey' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '支付宝回调', 'sys.pay.alipayNotifyUrl', '', 'Y', '系统配置-支付', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.pay.alipayNotifyUrl' AND `is_deleted` = 0);

-- ========== 小程序 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '小程序开关', 'sys.mini.enabled', '0', 'Y', '系统配置-小程序', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.mini.enabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '小程序AppId', 'sys.mini.appId', '', 'Y', '系统配置-小程序', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.mini.appId' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '小程序AppSecret', 'sys.mini.appSecret', '', 'Y', '系统配置-小程序', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.mini.appSecret' AND `is_deleted` = 0);

-- ========== 公众号 ==========
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '公众号开关', 'sys.mp.enabled', '0', 'Y', '系统配置-公众号', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.mp.enabled' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '公众号AppId', 'sys.mp.appId', '', 'Y', '系统配置-公众号', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.mp.appId' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '公众号AppSecret', 'sys.mp.appSecret', '', 'Y', '系统配置-公众号', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.mp.appSecret' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '公众号Token', 'sys.mp.token', '', 'Y', '系统配置-公众号', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.mp.token' AND `is_deleted` = 0);

INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`, `remark`, `create_by`)
SELECT '公众号AesKey', 'sys.mp.aesKey', '', 'Y', '系统配置-公众号', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `sys_config` WHERE `config_key` = 'sys.mp.aesKey' AND `is_deleted` = 0);

UPDATE `sys_menu` SET `remark` = '完整系统配置', `update_time` = NOW() WHERE `id` = 111;
