/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80012 (8.0.12)
 Source Host           : localhost:3306
 Source Schema         : mars

 Target Server Type    : MySQL
 Target Server Version : 80012 (8.0.12)
 File Encoding         : 65001

 Date: 12/07/2026 20:40:41
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sys_api_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_api_log`;
CREATE TABLE `sys_api_log`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `trace_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '链路ID',
  `request_method` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '请求方式',
  `request_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '请求地址',
  `class_method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '处理方法',
  `oper_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作人员',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作IP',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作地点',
  `browser` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '浏览器',
  `os` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作系统',
  `request_params` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '请求参数',
  `response_body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '响应结果',
  `response_code` int(11) NULL DEFAULT NULL COMMENT 'HTTP状态码',
  `status` tinyint(4) NULL DEFAULT 0 COMMENT '状态：0正常 1异常',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '错误信息',
  `cost_time` bigint(20) NULL DEFAULT NULL COMMENT '耗时(ms)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_api_log_create_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_api_log_oper_name`(`oper_name` ASC) USING BTREE,
  INDEX `idx_api_log_request_url`(`request_url`(191) ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '接口请求日志' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_api_log
-- ----------------------------
INSERT INTO `sys_api_log` VALUES (1, 'f40e506f09314a63921843caa1f45aa4', 'GET', '/api/route/getConstantRoutes', 'com.mars.admin.modules.base.controller.RouteController.getConstantRoutes()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":401,\"message\":\"Token无效\",\"data\":null,\"timestamp\":1782639510591,\"error\":true,\"success\":false}', 200, 0, NULL, 468, '2026-06-28 17:38:30');
INSERT INTO `sys_api_log` VALUES (2, 'e7403fc637bb41aab44c13c341394750', 'GET', '/api/auth/userinfo', 'com.mars.admin.modules.auth.AuthController.getUserInfo()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":400,\"message\":\"用户未登录\",\"data\":null,\"timestamp\":1782639510683,\"error\":true,\"success\":false}', 200, 0, NULL, 10, '2026-06-28 17:38:30');
INSERT INTO `sys_api_log` VALUES (3, 'cfb0578faa664da48fd26e8d9b804b66', 'POST', '/api/auth/login', 'com.mars.admin.modules.auth.AuthController.login()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '{\"username\":\"admin\",\"password\":\"***\"}', '{\"code\":200,\"message\":\"登录成功\",\"data\":{\"token\":\"97af912b-1d35-406c-aa7d-a356e0edb24e\",\"tokenType\":\"Bearer\",\"expiresIn\":2592000,\"loginType\":\"pc\",\"userInfo\":null,\"sysUserInfo\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2026-06-28 17:38:34\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"username\":\"admin\",\"nickname\":\"超级管理员\",\"realName\":\"系统管理员\",\"email\":\"admin@mars.com\",\"phone\":\"184****8369\",\"openId\":null,\"avatar\":\"http://150.158.49.140:9000/test/upload/2025/07/08/6a6007c5eea44aca847344b0ea689c36.jpg\",\"gender\":0,\"birthday\":\"2025-07-03\",\"status\":1,\"userType\":1,\"loginCount\":127,\"lastLoginTime\":\"2026-06-28 17:38:34\",\"lastLoginIp\":\"0:0:0:0:0:0:0:1\",\"passwordUpdateTime\":\"2025-07-04 11:19:05\",\"remark\":\"系统默认超级管理员\",\"roles\":null,\"depts\":null,\"posts\":null,\"roleIds\":null,\"deptIds\":null,\"postIds\":null,\"routes\":null},\"extraInfo\":{\"loginTime\":\"2026-06-28T17:38:34.8655516\",\"clientType\":\"PC\"}},\"timestamp\":1782639514865,\"error\":false,\"success\":true}', 200, 0, NULL, 208, '2026-06-28 17:38:34');
INSERT INTO `sys_api_log` VALUES (4, '572c1845f8ae4354ac92ddb2898bd4c2', 'GET', '/api/auth/userinfo', 'com.mars.admin.modules.auth.AuthController.getUserInfo()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"获取用户信息成功\",\"data\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2026-06-28 17:38:34\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"username\":\"admin\",\"nickname\":\"超级管理员\",\"realName\":\"系统管理员\",\"email\":\"admin@mars.com\",\"phone\":\"184****8369\",\"openId\":null,\"avatar\":\"http://150.158.49.140:9000/test/upload/2025/07/08/6a6007c5eea44aca847344b0ea689c36.jpg\",\"gender\":0,\"birthday\":\"2025-07-03\",\"status\":1,\"userType\":1,\"loginCount\":127,\"lastLoginTime\":\"2026-06-28 17:38:35\",\"lastLoginIp\":\"0:0:0:0:0:0:0:1\",\"passwordUpdateTime\":\"2025-07-04 11:19:05\",\"remark\":\"系统默认超级管理员\",\"roles\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-07-08 11:33:30\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"roleName\":\"超级管理员\",\"roleCode\":\"SUPER_ADMIN\",\"roleKey\":\"admin\",\"roleSort\":1,\"dataScope\":1,\"menuCheckStrictly\":1,\"deptCheckStrictly\":1,\"status\":1,\"isSystem\":1,\"description\":\"超级管理员\",\"remark\":\"\",\"menus\":null,\"depts\":null,\"menuIds\":null,\"deptIds\":null}],\"depts\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-28 23:29:14\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":100,\"parentId\":0,\"ancestors\":\"0\",\"deptName\":\"总公司\",\"deptCode\":\"HEAD_OFFICE\",\"orderNum\":0,\"leader\":\"admin\",\"phone\":\"18483678969\",\"email\":\"123@qq.com\",\"status\":1,\"isSystem\":1,\"remark\":\"1212111\",\"children\":null,\"parentName\":null}],\"posts\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"postCode\":\"CEO\",\"postName\":\"董事长\",\"postSort\":1,\"status\":1,\"isSystem\":1,\"remark\":null}],\"roleIds\":[1],\"deptIds\":[100],\"postIds\":[1],\"routes\":[{\"path\":\"/home\",\"component\":\"layout.base$view.home\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.home\",\"roles\":[\"R_ADMIN\"],\"icon\":\"ic:baseline-home\",\"title\":\"首页\",\"order\":0},\"name\":\"home\"},{\"path\":\"/manage\",\"component\":\"layout.base\",\"children\":[{\"path\":\"/manage/dict\",\"component\":\"view.manage_dict\",\"meta\":{\"hideInMenu\":false,\"ke...', 200, 0, NULL, 112, '2026-06-28 17:38:35');
INSERT INTO `sys_api_log` VALUES (5, 'ea08826b49384ece9b08838fa4ded735', 'GET', '/api/route/getConstantRoutes', 'com.mars.admin.modules.base.controller.RouteController.getConstantRoutes()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"操作成功\",\"data\":[],\"timestamp\":1782639515027,\"error\":false,\"success\":true}', 200, 0, NULL, 4, '2026-06-28 17:38:35');
INSERT INTO `sys_api_log` VALUES (6, '0cd64a09d41e472e9578ed1efebfee66', 'GET', '/api/route/getUserRoutes', 'com.mars.admin.modules.base.controller.RouteController.getUserRoutes()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"操作成功\",\"data\":{\"routes\":[{\"path\":\"/home\",\"component\":\"layout.base$view.home\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.home\",\"roles\":[],\"icon\":\"ic:baseline-home\",\"title\":\"首页\",\"order\":0},\"name\":\"home\",\"isFrame\":false},{\"path\":\"/manage\",\"component\":\"layout.base\",\"children\":[{\"path\":\"/manage/dict\",\"component\":\"view.manage_dict\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage_dict\",\"roles\":[\"SUPER_ADMIN\"],\"icon\":\"carbon:data-base\",\"title\":\"字典管理\",\"order\":6},\"name\":\"manage_dict\",\"isFrame\":false},{\"path\":\"/manage/config\",\"component\":\"view.manage_config\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage_config\",\"roles\":[\"SUPER_ADMIN\"],\"icon\":\"carbon:settings\",\"title\":\"参数设置\",\"order\":7},\"name\":\"manage_config\",\"isFrame\":false}],\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage\",\"roles\":[],\"icon\":\"hugeicons:ai-setting\",\"title\":\"系统管理\",\"order\":1},\"name\":\"manage\",\"isFrame\":false},{\"path\":\"/monitor\",\"component\":\"layout.base\",\"children\":[{\"path\":\"http://localhost:8080/api/druid/index.html\",\"component\":\"layout.base$view.mysqlconn\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.mysqlconn\",\"roles\":[],\"icon\":\"ic:outline-monitor-heart\",\"title\":\"连接监控\",\"order\":0},\"name\":\"mysqlconn\",\"isFrame\":true,\"originalUrl\":\"http://localhost:8080/api/druid/index.html\"},{\"path\":\"http://localhost:8080/api/doc.html\",\"component\":\"layout.base$view.apidoc\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.apidoc\",\"roles\":[],\"icon\":\"mingcute:doc-line\",\"title\":\"接口文档\",\"order\":0},\"name\":\"apidoc\",\"isFrame\":true,\"originalUrl\":\"http://localhost:8080/api/doc.html\"},{\"path\":\"/manage/system-monitor\",\"component\":\"view.manage_system-monitor\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage_system-monitor\",\"roles\":[\"SUPER_ADMIN\"],\"icon\":\"pepicons-pencil:monitor\",\"title\":\"系统监控\",\"order\":1},\"name\":\"manage_system-monitor\",\"isFrame\":false},{\"path\":\"/manage/cache-monitor\",\"component...', 200, 0, NULL, 21, '2026-06-28 17:38:35');
INSERT INTO `sys_api_log` VALUES (7, 'dd78b974c5c741eab96d89e3b3ba1dc0', 'GET', '/api/system/dict/tree', 'com.mars.admin.modules.system.controller.SysDictController.getDictTree()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"操作成功\",\"data\":[{\"data\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"dictName\":\"用户性别\",\"dictType\":\"sys_user_sex\",\"status\":1,\"remark\":\"用户性别列表\",\"dictDataList\":null},\"children\":[{\"data\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"dictSort\":1,\"dictLabel\":\"男\",\"dictValue\":\"0\",\"dictType\":\"sys_user_sex\",\"cssClass\":\"\",\"listClass\":\"\",\"isDefault\":\"Y\",\"status\":1,\"remark\":\"性别男\"},\"title\":\"男\",\"nodeType\":\"dictData\",\"isLeaf\":true,\"key\":\"data-1\"},{\"data\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":2,\"dictSort\":2,\"dictLabel\":\"女\",\"dictValue\":\"1\",\"dictType\":\"sys_user_sex\",\"cssClass\":\"\",\"listClass\":\"\",\"isDefault\":\"N\",\"status\":1,\"remark\":\"性别女\"},\"title\":\"女\",\"nodeType\":\"dictData\",\"isLeaf\":true,\"key\":\"data-2\"},{\"data\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":3,\"dictSort\":3,\"dictLabel\":\"未知\",\"dictValue\":\"2\",\"dictType\":\"sys_user_sex\",\"cssClass\":\"\",\"listClass\":\"\",\"isDefault\":\"N\",\"status\":1,\"remark\":\"性别未知\"},\"title\":\"未知\",\"nodeType\":\"dictData\",\"isLeaf\":true,\"key\":\"data-3\"}],\"title\":\"用户性别\",\"nodeType\":\"dictType\",\"isLeaf\":false,\"key\":\"type-1\"},{\"data\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":2,\"dictName\":\"菜单状态\",\"dictType\":\"sys_show_hide\",\"status\":1,\"remark\":\"菜单状态列表\",\"dictDataList\":null},\"children\":[{\"data\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":4,\"dictSort\":1,\"dictLabel\":\"显示\",\"dictValue\":\"0\",\"dictType\":\"sys_show_hide\",\"cssClass\":\"\",\"listClass\":\"primary\",\"isDefault\":\"Y\",\"status\":1,\"remark\":\"显示菜单\"},\"title\":\"显示\",\"nodeType...', 200, 0, NULL, 119, '2026-06-28 17:38:50');
INSERT INTO `sys_api_log` VALUES (8, '0b05c25a88cc47659f58648c0453baf1', 'GET', '/api/route/getConstantRoutes', 'com.mars.admin.modules.base.controller.RouteController.getConstantRoutes()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"操作成功\",\"data\":[],\"timestamp\":1782639532850,\"error\":false,\"success\":true}', 200, 0, NULL, 8, '2026-06-28 17:38:52');
INSERT INTO `sys_api_log` VALUES (9, 'e57ef71460b143fb9597c353a060424c', 'GET', '/api/auth/userinfo', 'com.mars.admin.modules.auth.AuthController.getUserInfo()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"获取用户信息成功\",\"data\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2026-06-28 17:38:34\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"username\":\"admin\",\"nickname\":\"超级管理员\",\"realName\":\"系统管理员\",\"email\":\"admin@mars.com\",\"phone\":\"184****8369\",\"openId\":null,\"avatar\":\"http://150.158.49.140:9000/test/upload/2025/07/08/6a6007c5eea44aca847344b0ea689c36.jpg\",\"gender\":0,\"birthday\":\"2025-07-03\",\"status\":1,\"userType\":1,\"loginCount\":127,\"lastLoginTime\":\"2026-06-28 17:38:35\",\"lastLoginIp\":\"0:0:0:0:0:0:0:1\",\"passwordUpdateTime\":\"2025-07-04 11:19:05\",\"remark\":\"系统默认超级管理员\",\"roles\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-07-08 11:33:30\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"roleName\":\"超级管理员\",\"roleCode\":\"SUPER_ADMIN\",\"roleKey\":\"admin\",\"roleSort\":1,\"dataScope\":1,\"menuCheckStrictly\":1,\"deptCheckStrictly\":1,\"status\":1,\"isSystem\":1,\"description\":\"超级管理员\",\"remark\":\"\",\"menus\":null,\"depts\":null,\"menuIds\":null,\"deptIds\":null}],\"depts\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-28 23:29:14\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":100,\"parentId\":0,\"ancestors\":\"0\",\"deptName\":\"总公司\",\"deptCode\":\"HEAD_OFFICE\",\"orderNum\":0,\"leader\":\"admin\",\"phone\":\"18483678969\",\"email\":\"123@qq.com\",\"status\":1,\"isSystem\":1,\"remark\":\"1212111\",\"children\":null,\"parentName\":null}],\"posts\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"postCode\":\"CEO\",\"postName\":\"董事长\",\"postSort\":1,\"status\":1,\"isSystem\":1,\"remark\":null}],\"roleIds\":[1],\"deptIds\":[100],\"postIds\":[1],\"routes\":[{\"path\":\"/home\",\"component\":\"layout.base$view.home\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.home\",\"roles\":[\"R_ADMIN\"],\"icon\":\"ic:baseline-home\",\"title\":\"首页\",\"order\":0},\"name\":\"home\"},{\"path\":\"/manage\",\"component\":\"layout.base\",\"children\":[{\"path\":\"/manage/dict\",\"component\":\"view.manage_dict\",\"meta\":{\"hideInMenu\":false,\"ke...', 200, 0, NULL, 57, '2026-06-28 17:38:52');
INSERT INTO `sys_api_log` VALUES (10, '689b4d94456c470b9fea9c7004480629', 'GET', '/api/route/getUserRoutes', 'com.mars.admin.modules.base.controller.RouteController.getUserRoutes()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"操作成功\",\"data\":{\"routes\":[{\"path\":\"/home\",\"component\":\"layout.base$view.home\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.home\",\"roles\":[],\"icon\":\"ic:baseline-home\",\"title\":\"首页\",\"order\":0},\"name\":\"home\",\"isFrame\":false},{\"path\":\"/manage\",\"component\":\"layout.base\",\"children\":[{\"path\":\"/manage/dict\",\"component\":\"view.manage_dict\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage_dict\",\"roles\":[\"SUPER_ADMIN\"],\"icon\":\"carbon:data-base\",\"title\":\"字典管理\",\"order\":6},\"name\":\"manage_dict\",\"isFrame\":false},{\"path\":\"/manage/config\",\"component\":\"view.manage_config\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage_config\",\"roles\":[\"SUPER_ADMIN\"],\"icon\":\"carbon:settings\",\"title\":\"参数设置\",\"order\":7},\"name\":\"manage_config\",\"isFrame\":false}],\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage\",\"roles\":[],\"icon\":\"hugeicons:ai-setting\",\"title\":\"系统管理\",\"order\":1},\"name\":\"manage\",\"isFrame\":false},{\"path\":\"/monitor\",\"component\":\"layout.base\",\"children\":[{\"path\":\"http://localhost:8080/api/druid/index.html\",\"component\":\"layout.base$view.mysqlconn\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.mysqlconn\",\"roles\":[],\"icon\":\"ic:outline-monitor-heart\",\"title\":\"连接监控\",\"order\":0},\"name\":\"mysqlconn\",\"isFrame\":true,\"originalUrl\":\"http://localhost:8080/api/druid/index.html\"},{\"path\":\"http://localhost:8080/api/doc.html\",\"component\":\"layout.base$view.apidoc\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.apidoc\",\"roles\":[],\"icon\":\"mingcute:doc-line\",\"title\":\"接口文档\",\"order\":0},\"name\":\"apidoc\",\"isFrame\":true,\"originalUrl\":\"http://localhost:8080/api/doc.html\"},{\"path\":\"/manage/system-monitor\",\"component\":\"view.manage_system-monitor\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage_system-monitor\",\"roles\":[\"SUPER_ADMIN\"],\"icon\":\"pepicons-pencil:monitor\",\"title\":\"系统监控\",\"order\":1},\"name\":\"manage_system-monitor\",\"isFrame\":false},{\"path\":\"/manage/cache-monitor\",\"component...', 200, 0, NULL, 11, '2026-06-28 17:38:52');
INSERT INTO `sys_api_log` VALUES (11, '31503a32c2194e629a93c3f7d85d1b48', 'GET', '/api/system/dept/tree', 'com.mars.admin.modules.system.controller.SysDeptController.tree()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"操作成功\",\"data\":[{\"deptName\":\"总公司\",\"leader\":\"admin\",\"orderNum\":0,\"pId\":0,\"updateTime\":\"2025-06-28T23:29:14\",\"remark\":\"1212111\",\"label\":\"总公司\",\"parentId\":0,\"isSystem\":1,\"createBy\":1,\"phone\":\"18483678969\",\"createTime\":\"2025-06-25T16:34:16\",\"updateBy\":1,\"children\":[{\"deptName\":\"技术部\",\"leader\":\"admin\",\"orderNum\":1,\"pId\":100,\"updateTime\":\"2025-06-28T22:10:01\",\"remark\":null,\"label\":\"技术部\",\"parentId\":100,\"isSystem\":1,\"createBy\":1,\"phone\":\"18483678969\",\"createTime\":\"2025-06-25T16:34:16\",\"updateBy\":null,\"id\":101,\"deptCode\":\"TECH_DEPT\",\"email\":\"123@qq.com\",\"status\":1},{\"deptName\":\"运营部\",\"leader\":\"admin\",\"orderNum\":2,\"pId\":100,\"updateTime\":\"2025-06-28T22:10:01\",\"remark\":null,\"label\":\"运营部\",\"parentId\":100,\"isSystem\":1,\"createBy\":1,\"phone\":\"18483678969\",\"createTime\":\"2025-06-25T16:34:16\",\"updateBy\":null,\"id\":102,\"deptCode\":\"OPERATION_DEPT\",\"email\":\"123@qq.com\",\"status\":1}],\"id\":100,\"deptCode\":\"HEAD_OFFICE\",\"email\":\"123@qq.com\",\"status\":1}],\"timestamp\":1782639536770,\"error\":false,\"success\":true}', 200, 0, NULL, 12, '2026-06-28 17:38:56');
INSERT INTO `sys_api_log` VALUES (12, '042b9f118c604a0b911c7e8d08eee46f', 'GET', '/api/system/post/pageList?current=1&size=10', 'com.mars.admin.modules.system.controller.SysPostController.pageList()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', 'org.apache.catalina.util.ParameterMap@3a6164d1', '{\"code\":200,\"message\":\"操作成功\",\"data\":{\"records\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"postCode\":\"CEO\",\"postName\":\"董事长\",\"postSort\":1,\"status\":1,\"isSystem\":1,\"remark\":null},{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":2,\"postCode\":\"CTO\",\"postName\":\"技术总监\",\"postSort\":2,\"status\":1,\"isSystem\":1,\"remark\":null},{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":3,\"postCode\":\"DEV\",\"postName\":\"开发工程师\",\"postSort\":3,\"status\":1,\"isSystem\":1,\"remark\":null},{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":4,\"postCode\":\"TEST\",\"postName\":\"测试工程师\",\"postSort\":4,\"status\":1,\"isSystem\":1,\"remark\":null}],\"pageNumber\":1,\"pageSize\":10,\"totalPage\":1,\"totalRow\":4},\"timestamp\":1782639537027,\"error\":false,\"success\":true}', 200, 0, NULL, 28, '2026-06-28 17:38:57');
INSERT INTO `sys_api_log` VALUES (13, '57e984514e9947d198ef2e63eca1f831', 'GET', '/api/system/logininfor/pageList?current=1&size=10&userName=&ipaddr=&status=&loginLocation=', 'com.mars.admin.modules.system.controller.SysLoginInfoController.pageList()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', 'org.apache.catalina.util.ParameterMap@3432546', '{\"code\":200,\"message\":\"操作成功\",\"data\":{\"records\":[{\"id\":154,\"userName\":\"admin\",\"ipaddr\":\"127.0.0.1\",\"loginLocation\":\"内网IP\",\"browser\":\"Google Chrome\",\"os\":\"Windows 10\",\"status\":\"1\",\"msg\":\"PC端登录成功\",\"loginTime\":\"2026-06-28 17:38:34\"},{\"id\":153,\"userName\":\"admin\",\"ipaddr\":\"127.0.0.1\",\"loginLocation\":\"内网IP\",\"browser\":\"Google Chrome\",\"os\":\"Windows 10\",\"status\":\"1\",\"msg\":\"PC端登录成功\",\"loginTime\":\"2026-06-19 09:43:33\"},{\"id\":152,\"userName\":\"admin\",\"ipaddr\":\"127.0.0.1\",\"loginLocation\":\"内网IP\",\"browser\":\"Google Chrome\",\"os\":\"Windows 10\",\"status\":\"1\",\"msg\":\"PC端登录成功\",\"loginTime\":\"2026-06-19 09:29:22\"},{\"id\":151,\"userName\":\"admin\",\"ipaddr\":\"127.0.0.1\",\"loginLocation\":\"内网IP\",\"browser\":\"Google Chrome\",\"os\":\"Windows 10\",\"status\":\"1\",\"msg\":\"PC端登录成功\",\"loginTime\":\"2026-06-19 09:28:13\"},{\"id\":150,\"userName\":\"admin\",\"ipaddr\":\"127.0.0.1\",\"loginLocation\":\"内网IP\",\"browser\":\"Google Chrome\",\"os\":\"Windows 10\",\"status\":\"1\",\"msg\":\"PC端登录成功\",\"loginTime\":\"2026-06-19 09:28:02\"},{\"id\":149,\"userName\":\"admin\",\"ipaddr\":\"127.0.0.1\",\"loginLocation\":\"内网IP\",\"browser\":\"Google Chrome\",\"os\":\"Windows 10\",\"status\":\"1\",\"msg\":\"PC端登录成功\",\"loginTime\":\"2026-06-19 09:27:56\"},{\"id\":148,\"userName\":\"admin\",\"ipaddr\":\"127.0.0.1\",\"loginLocation\":\"内网IP\",\"browser\":\"Google Chrome\",\"os\":\"Windows 10\",\"status\":\"1\",\"msg\":\"PC端登录成功\",\"loginTime\":\"2026-06-19 09:27:50\"},{\"id\":147,\"userName\":\"admin\",\"ipaddr\":\"127.0.0.1\",\"loginLocation\":\"内网IP\",\"browser\":\"Google Chrome\",\"os\":\"Windows 10\",\"status\":\"1\",\"msg\":\"PC端登录成功\",\"loginTime\":\"2026-06-19 09:27:49\"},{\"id\":146,\"userName\":\"admin\",\"ipaddr\":\"127.0.0.1\",\"loginLocation\":\"内网IP\",\"browser\":\"Google Chrome\",\"os\":\"Windows 10\",\"status\":\"1\",\"msg\":\"PC端登录成功\",\"loginTime\":\"2026-06-19 09:27:46\"},{\"id\":145,\"userName\":\"admin\",\"ipaddr\":\"127.0.0.1\",\"loginLocation\":\"内网IP\",\"browser\":\"Google Chrome\",\"os\":\"Windows 10\",\"status\":\"1\",\"msg\":\"PC端登录成功\",\"loginTime\":\"2026-06-19 09:27:44\"}],\"pageNumber\":1,\"pageSize\":10,\"totalPage\":16,\"totalRow\":154},\"timestamp\":1782639551588,\"error\":false,\"success\":true}', 200, 0, NULL, 18, '2026-06-28 17:39:11');
INSERT INTO `sys_api_log` VALUES (14, '8266274e27524c949a1cb0cfe1d476ac', 'GET', '/api/system/menu/tree', 'com.mars.admin.modules.system.controller.SysMenuController.tree()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"操作成功\",\"data\":[{\"createTime\":\"2025-06-26 16:06:53\",\"updateTime\":\"2025-07-08 14:07:38\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":1016,\"parentId\":0,\"menuName\":\"首页\",\"menuCode\":\"HOME\",\"menuType\":\"C\",\"routeName\":\"home\",\"routePath\":\"/home\",\"component\":\"layout.base$view.home\",\"redirect\":null,\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":null,\"icon\":\"ic:baseline-home\",\"orderNum\":0,\"isSystem\":1,\"remark\":null,\"children\":[],\"parentName\":null},{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-07-08 14:46:38\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"parentId\":0,\"menuName\":\"系统管理\",\"menuCode\":\"SYSTEM\",\"menuType\":\"M\",\"routeName\":\"manage\",\"routePath\":\"/manage\",\"component\":\"layout.base\",\"redirect\":null,\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"hugeicons:ai-setting\",\"orderNum\":1,\"isSystem\":1,\"remark\":null,\"children\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-26 15:02:40\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":105,\"parentId\":1,\"menuName\":\"字典管理\",\"menuCode\":\"DICT_MANAGE\",\"menuType\":\"C\",\"routeName\":\"manage_dict\",\"routePath\":\"/manage/dict\",\"component\":\"view.manage_dict\",\"redirect\":null,\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"system:dict:list\",\"icon\":\"dict\",\"orderNum\":6,\"isSystem\":1,\"remark\":null,\"children\":[],\"parentName\":null},{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-26 15:02:49\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":106,\"parentId\":1,\"menuName\":\"参数设置\",\"menuCode\":\"CONFIG_MANAGE\",\"menuType\":\"C\",\"routeName\":\"manage_config\",\"routePath\":\"/manage/config\",\"component\":\"view.manage_config\",\"redirect\":null,\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"system:config:list\",\"icon\":\"edit\",\"orderNum\":7,\"isSystem\":1,\"remark\":null,\"children\":[...', 200, 0, NULL, 19, '2026-06-28 17:39:15');
INSERT INTO `sys_api_log` VALUES (15, '1f129d242fa94057bd00874b78d8a940', 'GET', '/api/route/getConstantRoutes', 'com.mars.admin.modules.base.controller.RouteController.getConstantRoutes()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":401,\"message\":\"Token无效\",\"data\":null,\"timestamp\":1783859783008,\"error\":true,\"success\":false}', 200, 0, NULL, 429, '2026-07-12 20:36:23');
INSERT INTO `sys_api_log` VALUES (16, '1a9b15dc23094f4b950f66eac1906079', 'GET', '/api/auth/userinfo', 'com.mars.admin.modules.auth.AuthController.getUserInfo()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":400,\"message\":\"用户未登录\",\"data\":null,\"timestamp\":1783859783082,\"error\":true,\"success\":false}', 200, 0, NULL, 10, '2026-07-12 20:36:23');
INSERT INTO `sys_api_log` VALUES (17, '1f190fcfb73e4261a223835f157cbac1', 'POST', '/api/auth/login', 'com.mars.admin.modules.auth.AuthController.login()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '{\"username\":\"admin\",\"password\":\"***\"}', '{\"code\":200,\"message\":\"登录成功\",\"data\":{\"token\":\"6d1e05e2-8bd0-45c0-b49d-3396b82e3757\",\"tokenType\":\"Bearer\",\"expiresIn\":2592000,\"loginType\":\"pc\",\"userInfo\":null,\"sysUserInfo\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2026-07-12 20:36:25\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"username\":\"admin\",\"nickname\":\"超级管理员\",\"realName\":\"系统管理员\",\"email\":\"admin@mars.com\",\"phone\":\"184****8369\",\"openId\":null,\"avatar\":\"http://150.158.49.140:9000/test/upload/2025/07/08/6a6007c5eea44aca847344b0ea689c36.jpg\",\"gender\":0,\"birthday\":\"2025-07-03\",\"status\":1,\"userType\":1,\"loginCount\":127,\"lastLoginTime\":\"2026-07-12 20:36:25\",\"lastLoginIp\":\"0:0:0:0:0:0:0:1\",\"passwordUpdateTime\":\"2025-07-04 11:19:05\",\"remark\":\"系统默认超级管理员\",\"roles\":null,\"depts\":null,\"posts\":null,\"roleIds\":null,\"deptIds\":null,\"postIds\":null,\"routes\":null},\"extraInfo\":{\"loginTime\":\"2026-07-12T20:36:25.4660324\",\"clientType\":\"PC\"}},\"timestamp\":1783859785466,\"error\":false,\"success\":true}', 200, 0, NULL, 218, '2026-07-12 20:36:25');
INSERT INTO `sys_api_log` VALUES (18, 'b9d8341daff6493ca572e37f209b84c7', 'GET', '/api/auth/userinfo', 'com.mars.admin.modules.auth.AuthController.getUserInfo()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"获取用户信息成功\",\"data\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2026-07-12 20:36:25\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"username\":\"admin\",\"nickname\":\"超级管理员\",\"realName\":\"系统管理员\",\"email\":\"admin@mars.com\",\"phone\":\"184****8369\",\"openId\":null,\"avatar\":\"http://150.158.49.140:9000/test/upload/2025/07/08/6a6007c5eea44aca847344b0ea689c36.jpg\",\"gender\":0,\"birthday\":\"2025-07-03\",\"status\":1,\"userType\":1,\"loginCount\":127,\"lastLoginTime\":\"2026-07-12 20:36:25\",\"lastLoginIp\":\"0:0:0:0:0:0:0:1\",\"passwordUpdateTime\":\"2025-07-04 11:19:05\",\"remark\":\"系统默认超级管理员\",\"roles\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-07-08 11:33:30\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"roleName\":\"超级管理员\",\"roleCode\":\"SUPER_ADMIN\",\"roleKey\":\"admin\",\"roleSort\":1,\"dataScope\":1,\"menuCheckStrictly\":1,\"deptCheckStrictly\":1,\"status\":1,\"isSystem\":1,\"description\":\"超级管理员\",\"remark\":\"\",\"menus\":null,\"depts\":null,\"menuIds\":null,\"deptIds\":null}],\"depts\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-28 23:29:14\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":100,\"parentId\":0,\"ancestors\":\"0\",\"deptName\":\"总公司\",\"deptCode\":\"HEAD_OFFICE\",\"orderNum\":0,\"leader\":\"admin\",\"phone\":\"18483678969\",\"email\":\"123@qq.com\",\"status\":1,\"isSystem\":1,\"remark\":\"1212111\",\"children\":null,\"parentName\":null}],\"posts\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":1,\"postCode\":\"CEO\",\"postName\":\"董事长\",\"postSort\":1,\"status\":1,\"isSystem\":1,\"remark\":null}],\"roleIds\":[1],\"deptIds\":[100],\"postIds\":[1],\"routes\":[{\"path\":\"/home\",\"component\":\"layout.base$view.home\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.home\",\"roles\":[\"R_ADMIN\"],\"icon\":\"ic:baseline-home\",\"title\":\"首页\",\"order\":0},\"name\":\"home\"},{\"path\":\"/manage\",\"component\":\"layout.base\",\"children\":[{\"path\":\"/manage/dict\",\"component\":\"view.manage_dict\",\"meta\":{\"hideInMenu\":false,\"ke...', 200, 0, NULL, 202, '2026-07-12 20:36:25');
INSERT INTO `sys_api_log` VALUES (19, 'ce5ef8bbaacd49b293895fc465d69eae', 'GET', '/api/route/getConstantRoutes', 'com.mars.admin.modules.base.controller.RouteController.getConstantRoutes()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"操作成功\",\"data\":[],\"timestamp\":1783859785699,\"error\":false,\"success\":true}', 200, 0, NULL, 3, '2026-07-12 20:36:25');
INSERT INTO `sys_api_log` VALUES (20, 'b365027ae6e54c0486776526e01a628d', 'GET', '/api/route/getUserRoutes', 'com.mars.admin.modules.base.controller.RouteController.getUserRoutes()', NULL, '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '', '{\"code\":200,\"message\":\"操作成功\",\"data\":{\"routes\":[{\"path\":\"/home\",\"component\":\"layout.base$view.home\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.home\",\"roles\":[],\"icon\":\"ic:baseline-home\",\"title\":\"首页\",\"order\":0},\"name\":\"home\",\"isFrame\":false},{\"path\":\"/manage\",\"component\":\"layout.base\",\"children\":[{\"path\":\"/manage/dict\",\"component\":\"view.manage_dict\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage_dict\",\"roles\":[\"SUPER_ADMIN\"],\"icon\":\"carbon:data-base\",\"title\":\"字典管理\",\"order\":6},\"name\":\"manage_dict\",\"isFrame\":false},{\"path\":\"/manage/config\",\"component\":\"view.manage_config\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage_config\",\"roles\":[\"SUPER_ADMIN\"],\"icon\":\"carbon:settings\",\"title\":\"参数设置\",\"order\":7},\"name\":\"manage_config\",\"isFrame\":false}],\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage\",\"roles\":[],\"icon\":\"hugeicons:ai-setting\",\"title\":\"系统管理\",\"order\":1},\"name\":\"manage\",\"isFrame\":false},{\"path\":\"/monitor\",\"component\":\"layout.base\",\"children\":[{\"path\":\"http://localhost:8080/api/druid/index.html\",\"component\":\"layout.base$view.mysqlconn\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.mysqlconn\",\"roles\":[],\"icon\":\"ic:outline-monitor-heart\",\"title\":\"连接监控\",\"order\":0},\"name\":\"mysqlconn\",\"isFrame\":true,\"originalUrl\":\"http://localhost:8080/api/druid/index.html\"},{\"path\":\"http://localhost:8080/api/doc.html\",\"component\":\"layout.base$view.apidoc\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.apidoc\",\"roles\":[],\"icon\":\"mingcute:doc-line\",\"title\":\"接口文档\",\"order\":0},\"name\":\"apidoc\",\"isFrame\":true,\"originalUrl\":\"http://localhost:8080/api/doc.html\"},{\"path\":\"/manage/system-monitor\",\"component\":\"view.manage_system-monitor\",\"meta\":{\"hideInMenu\":false,\"keepAlive\":false,\"i18nKey\":\"route.manage_system-monitor\",\"roles\":[\"SUPER_ADMIN\"],\"icon\":\"pepicons-pencil:monitor\",\"title\":\"系统监控\",\"order\":1},\"name\":\"manage_system-monitor\",\"isFrame\":false},{\"path\":\"/manage/cache-monitor\",\"component...', 200, 0, NULL, 22, '2026-07-12 20:36:25');

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'N' COMMENT '系统内置：Y-是，N-否',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_config_key`(`config_key` ASC) USING BTREE,
  INDEX `idx_config_type`(`config_type` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '参数配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', '初始化密码 123456', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', '深色主题theme-dark，浅色主题theme-light', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '3' COMMENT '计划执行错误策略',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '1' COMMENT '状态（0正常 1暂停）',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint NULL DEFAULT NULL COMMENT '创建人',
  `update_by` bigint NULL DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '定时任务调度表' ROW_FORMAT = DYNAMIC;

INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'marsTask.ryNoParams', '0/30 * * * * ?', '3', '1', '1', '有参示例：marsTask.ryParams(\'hello\')', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, NULL, 0, NULL);

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '0' COMMENT '执行状态（0成功 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_job_log_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '部门ID',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父部门ID，0为根部门',
  `ancestors` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '部门名称',
  `dept_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '部门编码',
  `order_num` int(11) NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态：0-停用，1-正常',
  `is_system` tinyint(1) NULL DEFAULT 0 COMMENT '是否系统部门：0-否，1-是(不可删除)',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_dept_code`(`dept_code` ASC) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_order_num`(`order_num` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 109 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '总公司', 'HEAD_OFFICE', 0, 'admin', '18483678969', '123@qq.com', 1, 1, '1212111', '2025-06-25 16:34:16', '2025-06-28 23:29:14', 1, 1, 0, NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '技术部', 'TECH_DEPT', 1, 'admin', '18483678969', '123@qq.com', 1, 1, NULL, '2025-06-25 16:34:16', '2025-06-28 22:10:01', 1, NULL, 0, NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '运营部', 'OPERATION_DEPT', 2, 'admin', '18483678969', '123@qq.com', 1, 1, NULL, '2025-06-25 16:34:16', '2025-06-28 22:10:01', 1, NULL, 0, NULL);
INSERT INTO `sys_dept` VALUES (103, 100, '0,100', '财务部', 'FINANCE_DEPT', 3, 'admin', '18483678969', '123@qq.com', 1, 1, NULL, '2025-06-25 16:34:16', '2025-06-28 22:11:17', 1, NULL, 1, '2025-06-28 22:11:17');
INSERT INTO `sys_dept` VALUES (104, 100, '0,100', '11', '212', 0, '12', '18483678369', '123@qq.com', 1, NULL, '1212', '2025-06-28 22:16:30', '2025-06-28 23:27:43', 1, NULL, 1, '2025-06-28 23:27:43');
INSERT INTO `sys_dept` VALUES (105, 100, '0,100', '11', '11', 22, '11', '18483678369', '123@qq.com', 1, NULL, '', '2025-06-28 23:29:45', '2025-06-28 23:30:16', 1, NULL, 1, '2025-06-28 23:30:16');
INSERT INTO `sys_dept` VALUES (108, 100, '0,100', '11', '2121233', 0, '12', '18483678369', '123@qq.com', 1, NULL, '', '2025-06-28 23:33:59', '2025-06-28 23:34:17', 1, NULL, 1, '2025-06-28 23:34:17');

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int(11) NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '样式属性',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'N' COMMENT '是否默认：Y-是，N-否',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态：0-停用，1-正常',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_dict_type`(`dict_type` ASC) USING BTREE,
  INDEX `idx_dict_sort`(`dict_sort` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '字典数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', 1, '性别男', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', 1, '性别女', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', 1, '性别未知', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', 1, '显示菜单', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', 1, '隐藏菜单', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', 1, '正常状态', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', 1, '停用状态', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_data` VALUES (8, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', 1, '系统默认是', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_data` VALUES (9, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', 1, '系统默认否', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_data` VALUES (10, 0, '1', '1', 'test', '', '', 'N', 1, '', '2025-07-08 13:54:37', '2025-07-08 13:54:41', NULL, NULL, 1, '2025-07-08 13:54:41');

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '字典类型',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态：0-停用，1-正常',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_dict_type`(`dict_type` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '字典类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', 1, '用户性别列表', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', 1, '菜单状态列表', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', 1, '系统开关列表', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', 1, '任务状态列表', '2025-06-25 16:34:16', '2025-07-01 11:43:42', 1, NULL, 1, '2025-07-01 11:43:42');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', 1, '任务分组列表', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', 1, '系统是否列表', '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_dict_type` VALUES (7, '测试', 'test', 1, '', '2025-07-08 13:54:29', '2025-07-08 13:54:44', 1, NULL, 1, '2025-07-08 13:54:44');

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '0' COMMENT '登录状态：0-成功，1-失败',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '访问时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_name`(`user_name` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_login_time`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 156 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统访问记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (1, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '0', '密码错误', '2025-06-25 21:04:58');
INSERT INTO `sys_logininfor` VALUES (2, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '0', '密码错误', '2025-06-25 21:05:07');
INSERT INTO `sys_logininfor` VALUES (3, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '0', '密码错误', '2025-06-25 21:06:52');
INSERT INTO `sys_logininfor` VALUES (4, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-25 21:07:03');
INSERT INTO `sys_logininfor` VALUES (5, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-25 22:35:10');
INSERT INTO `sys_logininfor` VALUES (6, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-25 22:55:40');
INSERT INTO `sys_logininfor` VALUES (7, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-25 22:59:21');
INSERT INTO `sys_logininfor` VALUES (8, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-25 23:02:06');
INSERT INTO `sys_logininfor` VALUES (9, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '2', '退出成功', '2025-06-25 23:04:17');
INSERT INTO `sys_logininfor` VALUES (10, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-25 23:04:30');
INSERT INTO `sys_logininfor` VALUES (11, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-25 23:05:48');
INSERT INTO `sys_logininfor` VALUES (12, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-25 23:06:14');
INSERT INTO `sys_logininfor` VALUES (13, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 14:12:05');
INSERT INTO `sys_logininfor` VALUES (14, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 14:12:26');
INSERT INTO `sys_logininfor` VALUES (15, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 14:12:38');
INSERT INTO `sys_logininfor` VALUES (16, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 14:12:52');
INSERT INTO `sys_logininfor` VALUES (17, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 14:22:11');
INSERT INTO `sys_logininfor` VALUES (18, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 14:29:03');
INSERT INTO `sys_logininfor` VALUES (19, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 14:29:15');
INSERT INTO `sys_logininfor` VALUES (20, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 14:56:07');
INSERT INTO `sys_logininfor` VALUES (21, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 15:12:03');
INSERT INTO `sys_logininfor` VALUES (22, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 15:20:28');
INSERT INTO `sys_logininfor` VALUES (23, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:11:27');
INSERT INTO `sys_logininfor` VALUES (24, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:17:44');
INSERT INTO `sys_logininfor` VALUES (25, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:22:15');
INSERT INTO `sys_logininfor` VALUES (26, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:22:31');
INSERT INTO `sys_logininfor` VALUES (27, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:25:10');
INSERT INTO `sys_logininfor` VALUES (28, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:29:20');
INSERT INTO `sys_logininfor` VALUES (29, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:29:27');
INSERT INTO `sys_logininfor` VALUES (30, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:31:04');
INSERT INTO `sys_logininfor` VALUES (31, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:35:42');
INSERT INTO `sys_logininfor` VALUES (32, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:35:52');
INSERT INTO `sys_logininfor` VALUES (33, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:43:50');
INSERT INTO `sys_logininfor` VALUES (34, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:43:57');
INSERT INTO `sys_logininfor` VALUES (35, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:44:10');
INSERT INTO `sys_logininfor` VALUES (36, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:44:52');
INSERT INTO `sys_logininfor` VALUES (37, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:45:46');
INSERT INTO `sys_logininfor` VALUES (38, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-26 17:52:00');
INSERT INTO `sys_logininfor` VALUES (39, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-28 10:59:37');
INSERT INTO `sys_logininfor` VALUES (40, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-28 11:03:23');
INSERT INTO `sys_logininfor` VALUES (41, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-28 11:17:13');
INSERT INTO `sys_logininfor` VALUES (42, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-28 21:36:03');
INSERT INTO `sys_logininfor` VALUES (43, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-28 21:36:30');
INSERT INTO `sys_logininfor` VALUES (44, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-28 23:27:29');
INSERT INTO `sys_logininfor` VALUES (45, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-30 21:48:56');
INSERT INTO `sys_logininfor` VALUES (46, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-30 21:58:53');
INSERT INTO `sys_logininfor` VALUES (47, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-30 22:01:00');
INSERT INTO `sys_logininfor` VALUES (48, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-06-30 22:04:20');
INSERT INTO `sys_logininfor` VALUES (49, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:03:26');
INSERT INTO `sys_logininfor` VALUES (50, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:07:10');
INSERT INTO `sys_logininfor` VALUES (51, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:09:06');
INSERT INTO `sys_logininfor` VALUES (52, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:13:59');
INSERT INTO `sys_logininfor` VALUES (53, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:16:22');
INSERT INTO `sys_logininfor` VALUES (54, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:22:15');
INSERT INTO `sys_logininfor` VALUES (55, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:25:02');
INSERT INTO `sys_logininfor` VALUES (56, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:26:55');
INSERT INTO `sys_logininfor` VALUES (57, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:27:25');
INSERT INTO `sys_logininfor` VALUES (58, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:28:37');
INSERT INTO `sys_logininfor` VALUES (59, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:32:37');
INSERT INTO `sys_logininfor` VALUES (60, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:35:21');
INSERT INTO `sys_logininfor` VALUES (61, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:40:18');
INSERT INTO `sys_logininfor` VALUES (62, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:49:36');
INSERT INTO `sys_logininfor` VALUES (63, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 14:56:28');
INSERT INTO `sys_logininfor` VALUES (64, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 15:05:29');
INSERT INTO `sys_logininfor` VALUES (65, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 15:11:43');
INSERT INTO `sys_logininfor` VALUES (66, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 15:18:02');
INSERT INTO `sys_logininfor` VALUES (67, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 15:37:26');
INSERT INTO `sys_logininfor` VALUES (68, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 15:45:31');
INSERT INTO `sys_logininfor` VALUES (69, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 15:46:22');
INSERT INTO `sys_logininfor` VALUES (70, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 15:50:37');
INSERT INTO `sys_logininfor` VALUES (71, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 15:55:13');
INSERT INTO `sys_logininfor` VALUES (72, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 15:58:24');
INSERT INTO `sys_logininfor` VALUES (73, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 16:07:09');
INSERT INTO `sys_logininfor` VALUES (74, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 16:07:12');
INSERT INTO `sys_logininfor` VALUES (75, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 16:08:58');
INSERT INTO `sys_logininfor` VALUES (76, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 16:14:17');
INSERT INTO `sys_logininfor` VALUES (77, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 16:50:11');
INSERT INTO `sys_logininfor` VALUES (78, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 17:26:20');
INSERT INTO `sys_logininfor` VALUES (79, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 17:37:35');
INSERT INTO `sys_logininfor` VALUES (80, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 17:43:08');
INSERT INTO `sys_logininfor` VALUES (81, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 18:05:14');
INSERT INTO `sys_logininfor` VALUES (82, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 19:32:45');
INSERT INTO `sys_logininfor` VALUES (83, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 20:10:55');
INSERT INTO `sys_logininfor` VALUES (84, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 20:11:04');
INSERT INTO `sys_logininfor` VALUES (85, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 20:11:16');
INSERT INTO `sys_logininfor` VALUES (86, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 20:14:37');
INSERT INTO `sys_logininfor` VALUES (87, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 20:16:14');
INSERT INTO `sys_logininfor` VALUES (88, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 20:19:12');
INSERT INTO `sys_logininfor` VALUES (89, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 20:25:12');
INSERT INTO `sys_logininfor` VALUES (90, 'admin', '0:0:0:0:0:0:0:1', NULL, NULL, NULL, '1', '登录成功', '2025-07-01 22:17:41');
INSERT INTO `sys_logininfor` VALUES (91, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 13:55:36');
INSERT INTO `sys_logininfor` VALUES (92, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:24:48');
INSERT INTO `sys_logininfor` VALUES (93, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:42:17');
INSERT INTO `sys_logininfor` VALUES (94, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:47:27');
INSERT INTO `sys_logininfor` VALUES (95, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:48:07');
INSERT INTO `sys_logininfor` VALUES (96, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:48:28');
INSERT INTO `sys_logininfor` VALUES (97, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:48:52');
INSERT INTO `sys_logininfor` VALUES (98, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:50:08');
INSERT INTO `sys_logininfor` VALUES (99, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:51:01');
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:52:15');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:53:41');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:54:25');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 14:58:41');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 15:48:20');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 16:01:37');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 16:48:44');
INSERT INTO `sys_logininfor` VALUES (107, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 16:49:58');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 17:06:47');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-03 17:08:45');
INSERT INTO `sys_logininfor` VALUES (110, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-04 09:56:06');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-04 10:36:19');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '密码错误', '2025-07-04 11:10:58');
INSERT INTO `sys_logininfor` VALUES (113, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-04 11:11:04');
INSERT INTO `sys_logininfor` VALUES (114, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-04 11:11:36');
INSERT INTO `sys_logininfor` VALUES (115, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-04 13:46:54');
INSERT INTO `sys_logininfor` VALUES (116, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-04 13:56:25');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-04 14:43:37');
INSERT INTO `sys_logininfor` VALUES (118, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-04 15:57:49');
INSERT INTO `sys_logininfor` VALUES (119, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-04 16:55:58');
INSERT INTO `sys_logininfor` VALUES (120, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 11:25:55');
INSERT INTO `sys_logininfor` VALUES (121, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 11:31:28');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 11:33:37');
INSERT INTO `sys_logininfor` VALUES (123, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 11:50:33');
INSERT INTO `sys_logininfor` VALUES (124, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 11:52:34');
INSERT INTO `sys_logininfor` VALUES (125, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 11:54:26');
INSERT INTO `sys_logininfor` VALUES (126, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 11:58:15');
INSERT INTO `sys_logininfor` VALUES (127, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 12:00:39');
INSERT INTO `sys_logininfor` VALUES (128, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 13:49:02');
INSERT INTO `sys_logininfor` VALUES (129, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 13:55:48');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 14:26:58');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 15:27:08');
INSERT INTO `sys_logininfor` VALUES (132, 'admin', '0:0:0:0:0:0:0:1', '内网IP', 'Google Chrome', 'Windows 10', '0', '登录成功', '2025-07-08 15:55:32');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '0', 'PC端登录成功', '2025-07-08 17:07:08');
INSERT INTO `sys_logininfor` VALUES (134, 'admin', '127.0.0.1', '内网IP', 'Microsoft Edge', 'Windows 10', '0', 'PC端登录成功', '2025-07-08 17:34:41');
INSERT INTO `sys_logininfor` VALUES (135, 'admin', '127.0.0.1', '内网IP', 'Microsoft Edge', 'Windows 10', '0', 'PC端登录成功', '2025-07-08 17:38:47');
INSERT INTO `sys_logininfor` VALUES (136, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '0', 'PC端登录成功', '2025-07-09 15:29:31');
INSERT INTO `sys_logininfor` VALUES (137, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '0', 'PC端登录成功', '2025-07-09 15:46:15');
INSERT INTO `sys_logininfor` VALUES (138, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '0', 'PC端登录成功', '2025-07-09 15:47:45');
INSERT INTO `sys_logininfor` VALUES (139, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '0', 'PC端登录成功', '2025-07-09 15:49:53');
INSERT INTO `sys_logininfor` VALUES (140, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '0', 'PC端登录成功', '2025-07-09 15:54:13');
INSERT INTO `sys_logininfor` VALUES (141, 'admin', '127.0.0.1', '内网IP', 'Microsoft Edge', 'Windows 10', '0', 'PC端登录成功', '2025-07-09 15:54:24');
INSERT INTO `sys_logininfor` VALUES (142, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '0', 'PC端登录成功', '2025-07-09 15:54:30');
INSERT INTO `sys_logininfor` VALUES (143, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '0', 'PC端登录成功', '2025-07-09 16:25:08');
INSERT INTO `sys_logininfor` VALUES (144, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-06-19 09:16:21');
INSERT INTO `sys_logininfor` VALUES (145, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-06-19 09:27:44');
INSERT INTO `sys_logininfor` VALUES (146, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-06-19 09:27:46');
INSERT INTO `sys_logininfor` VALUES (147, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-06-19 09:27:49');
INSERT INTO `sys_logininfor` VALUES (148, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-06-19 09:27:50');
INSERT INTO `sys_logininfor` VALUES (149, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-06-19 09:27:56');
INSERT INTO `sys_logininfor` VALUES (150, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-06-19 09:28:02');
INSERT INTO `sys_logininfor` VALUES (151, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-06-19 09:28:13');
INSERT INTO `sys_logininfor` VALUES (152, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-06-19 09:29:22');
INSERT INTO `sys_logininfor` VALUES (153, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-06-19 09:43:33');
INSERT INTO `sys_logininfor` VALUES (154, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-06-28 17:38:34');
INSERT INTO `sys_logininfor` VALUES (155, 'admin', '127.0.0.1', '内网IP', 'Google Chrome', 'Windows 10', '1', 'PC端登录成功', '2026-07-12 20:36:25');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父菜单ID，0为根菜单',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单名称',
  `menu_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单编码',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单类型：M-目录，C-菜单，F-按钮',
  `route_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '路由名称',
  `route_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '路由地址',
  `component` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '组件路径',
  `redirect` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '重定向地址',
  `query_param` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '路由参数',
  `is_frame` tinyint(1) NULL DEFAULT 1 COMMENT '是否为外链：0-是，1-否',
  `is_cache` tinyint(1) NULL DEFAULT 0 COMMENT '是否缓存：0-缓存，1-不缓存',
  `menu_type_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '' COMMENT '菜单类型标识',
  `visible` tinyint(1) NULL DEFAULT 1 COMMENT '菜单状态：0-隐藏，1-显示',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '菜单状态：0-停用，1-正常',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '菜单图标',
  `order_num` int(11) NULL DEFAULT 0 COMMENT '显示顺序',
  `is_system` tinyint(1) NULL DEFAULT 0 COMMENT '是否系统菜单：0-否，1-是(不可删除)',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_menu_code`(`menu_code` ASC) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE,
  INDEX `idx_menu_type`(`menu_type` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_visible`(`visible` ASC) USING BTREE,
  INDEX `idx_order_num`(`order_num` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30312 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统菜单权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, 0, '系统管理', 'SYSTEM', 'M', 'manage', '/manage', 'layout.base', NULL, NULL, 1, 0, '', 1, 1, '', 'hugeicons:ai-setting', 1, 1, NULL, '2025-06-25 16:34:16', '2025-07-08 14:46:38', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (2, 0, '系统运维', 'MONITOR', 'M', 'monitor', '/monitor', 'layout.base', NULL, NULL, 1, 0, '', 1, 1, '', 'pepicons-pencil:monitor', 2, 1, NULL, '2025-06-25 16:34:16', '2025-07-08 14:29:08', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (3, 0, '系统工具', 'TOOL', 'M', 'tool', '/tool', 'layout.base', NULL, NULL, 1, 0, '', 1, 1, '', 'tool', 3, 1, NULL, '2025-06-25 16:34:16', '2025-07-08 13:59:51', 1, NULL, 1, '2025-07-08 13:59:51');
INSERT INTO `sys_menu` VALUES (100, 1018, '用户列表', 'USER_MANAGE', 'C', 'manage_user', '/manage/user', 'view.manage_user', NULL, NULL, 1, 0, '', 1, 1, 'system:user:list', 'tabler:users', 1, 1, NULL, '2025-06-25 16:34:16', '2025-07-08 14:51:22', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (101, 1017, '角色管理', 'ROLE_MANAGE', 'C', 'manage_role', '/manage/role', 'view.manage_role', NULL, NULL, 1, 0, '', 1, 1, 'system:role:list', 'peoples', 2, 1, NULL, '2025-06-25 16:34:16', '2025-06-30 21:54:17', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (102, 1017, '菜单管理', 'MENU_MANAGE', 'C', 'manage_menu', '/manage/menu', 'view.manage_menu', NULL, NULL, 1, 0, '', 1, 1, 'system:menu:list', 'bi:menu-button-wide', 3, 1, NULL, '2025-06-25 16:34:16', '2025-07-08 14:35:09', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (103, 30306, '部门管理', 'DEPT_MANAGE', 'C', 'manage_dept', '/manage/dept', 'view.manage_dept', NULL, NULL, 1, 0, '', 1, 1, 'system:dept:list', 'fluent:organization-32-regular', 4, 1, NULL, '2025-06-25 16:34:16', '2025-07-08 14:23:43', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (104, 30306, '岗位管理', 'POST_MANAGE', 'C', 'manage_post', '/manage/post', 'view.manage_post', NULL, NULL, 1, 0, '', 1, 1, 'system:post:list', 'post', 5, 1, NULL, '2025-06-25 16:34:16', '2025-07-03 15:46:58', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (105, 1, '字典管理', 'DICT_MANAGE', 'C', 'manage_dict', '/manage/dict', 'view.manage_dict', NULL, NULL, 1, 0, '', 1, 1, 'system:dict:list', 'dict', 6, 1, NULL, '2025-06-25 16:34:16', '2025-06-26 15:02:40', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (106, 1, '参数设置', 'CONFIG_MANAGE', 'C', 'manage_config', '/manage/config', 'view.manage_config', NULL, NULL, 1, 0, '', 1, 1, 'system:config:list', 'edit', 7, 1, NULL, '2025-06-25 16:34:16', '2025-06-26 15:02:49', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (110, 1, '定时任务', 'JOB_MANAGE', 'C', 'manage_job', '/manage/job', 'view.manage_job', NULL, NULL, 1, 0, '', 1, 1, 'system:job:list', 'mdi:clock-outline', 8, 1, '定时任务菜单', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (111, 1, '系统配置', 'SYS_SETTING', 'C', 'manage_sys-setting', '/manage/sys-setting', 'view.manage_sys-setting', NULL, NULL, 1, 0, '', 1, 1, 'system:sysSetting:list', 'carbon:settings-adjust', 9, 1, '系统配置（站点/水印/安全/文件）', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (107, 2, '缓存监控', 'CACHE_MONITOR', 'C', 'manage_cache-monitor', '/manage/cache-monitor', 'view.manage_cache-monitor', NULL, NULL, 1, 0, '', 1, 1, 'system:cache:monitor', 'material-symbols:monitor-heart-outline', 8, 1, NULL, '2025-07-01 15:02:21', '2025-07-08 14:21:07', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (108, 2, '缓存列表', 'CACHE_LIST', 'C', 'manage_cache-list', '/manage/cache-list', 'view.manage_cache-list', NULL, NULL, 1, 0, '', 1, 1, 'system:cache:list', 'mdi:database-search', 9, 1, NULL, '2025-07-01 15:02:21', '2025-07-04 15:07:53', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (109, 2, '系统监控', 'SYSTEM_MONITOR', 'C', 'manage_system-monitor', '/manage/system-monitor', 'view.manage_system-monitor', NULL, NULL, 1, 0, '', 1, 1, 'system:monitor:info', 'pepicons-pencil:monitor', 1, 0, NULL, '2025-07-04 14:47:37', '2025-07-08 14:17:20', NULL, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1100, 110, '任务查询', 'JOB_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:job:query', '', 1, 1, NULL, '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1101, 110, '任务新增', 'JOB_ADD', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:job:add', '', 2, 1, NULL, '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1102, 110, '任务修改', 'JOB_EDIT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:job:edit', '', 3, 1, NULL, '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1103, 110, '任务删除', 'JOB_REMOVE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:job:remove', '', 4, 1, NULL, '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (301, 0, '文件管理', 'FILE_MANAGE', 'M', 'file-manage', '/file-manage', '', NULL, NULL, 1, 0, '', 1, 1, '', 'clarity:directory-line', 11, 0, '文件管理主菜单', '2025-07-01 20:04:43', '2025-07-08 15:04:14', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (302, 301, '文件列表', 'FILE_LIST', 'C', 'manage_file-manage', '/manage/file-manage', 'view.manage_file-manage', NULL, NULL, 1, 0, '', 1, 1, 'system:file:list', 'octicon:file-directory-open-fill-24', 1, 0, '文件列表管理', '2025-07-01 20:04:43', '2025-07-08 14:49:57', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (303, 301, 'OSS配置', 'OSS_CONFIG', 'C', 'manage_oss-config', '/manage/oss-config', 'view.manage_oss-config', NULL, NULL, 1, 0, '', 0, 1, 'system:ossConfig:list', 'ic:round-storage', 2, 0, 'OSS配置管理（已迁移至系统配置-文件配置）', '2025-07-01 20:04:43', '2025-07-01 20:24:49', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (1000, 100, '用户查询', 'USER_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:user:query', '', 1, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1001, 100, '用户新增', 'USER_ADD', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:user:add', '', 2, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1002, 100, '用户修改', 'USER_EDIT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:user:edit', '', 3, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1003, 100, '用户删除', 'USER_DELETE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:user:remove', '', 4, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1004, 100, '用户导出', 'USER_EXPORT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:user:export', '', 5, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1005, 100, '用户导入', 'USER_IMPORT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:user:import', '', 6, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1006, 100, '重置密码', 'USER_RESET_PWD', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:user:resetPwd', '', 7, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1007, 101, '角色查询', 'ROLE_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:role:query', '', 1, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1008, 101, '角色新增', 'ROLE_ADD', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:role:add', '', 2, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1009, 101, '角色修改', 'ROLE_EDIT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:role:edit', '', 3, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1010, 101, '角色删除', 'ROLE_DELETE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:role:remove', '', 4, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1011, 101, '角色导出', 'ROLE_EXPORT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:role:export', '', 5, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1012, 102, '菜单查询', 'MENU_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:menu:query', '', 1, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1013, 102, '菜单新增', 'MENU_ADD', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:menu:add', '', 2, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1014, 102, '菜单修改', 'MENU_EDIT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:menu:edit', '', 3, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1015, 102, '菜单删除', 'MENU_DELETE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:menu:remove', '', 4, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1016, 0, '首页', 'HOME', 'C', 'home', '/home', 'layout.base$view.home', NULL, NULL, 1, 0, '', 1, 1, NULL, 'ic:baseline-home', 0, 1, NULL, '2025-06-26 16:06:53', '2025-07-08 14:07:38', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1017, 0, '权限管理', 'POWER', 'M', 'power', '/power', '', '', NULL, 1, 0, '', 1, 1, '', 'icon-park-outline:permissions', 20, NULL, NULL, '2025-06-30 21:51:59', '2025-07-08 14:33:08', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1018, 0, '用户管理', 'USER', 'M', 'user', '/user', '', '', NULL, 1, 0, '', 1, 1, '', 'tabler:users', 30, NULL, NULL, '2025-06-30 21:56:53', '2025-07-08 14:51:11', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (1070, 107, '缓存监控查询', 'CACHE_MONITOR_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:cache:monitor:query', '', 1, 1, NULL, '2025-07-01 15:02:52', '2025-07-01 15:02:52', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1071, 107, '缓存监控刷新', 'CACHE_MONITOR_REFRESH', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:cache:monitor:refresh', '', 2, 1, NULL, '2025-07-01 15:02:52', '2025-07-01 15:02:52', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1072, 107, '缓存统计查询', 'CACHE_STATS_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:cache:stats:query', '', 3, 1, NULL, '2025-07-01 15:02:52', '2025-07-01 15:02:52', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1080, 108, '缓存列表查询', 'CACHE_LIST_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:cache:list:query', '', 1, 1, NULL, '2025-07-01 15:02:58', '2025-07-01 15:02:58', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1081, 108, '缓存详情查看', 'CACHE_DETAIL_VIEW', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:cache:detail:view', '', 2, 1, NULL, '2025-07-01 15:02:58', '2025-07-01 15:02:58', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1082, 108, '缓存删除', 'CACHE_DELETE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:cache:delete', '', 3, 1, NULL, '2025-07-01 15:02:58', '2025-07-01 15:02:58', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1083, 108, '缓存批量删除', 'CACHE_BATCH_DELETE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:cache:batch:delete', '', 4, 1, NULL, '2025-07-01 15:02:58', '2025-07-01 15:02:58', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (1084, 108, '缓存空间清空', 'CACHE_SPACE_CLEAR', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:cache:space:clear', '', 5, 1, NULL, '2025-07-01 15:02:58', '2025-07-01 15:02:58', 1, NULL, 0, NULL);
INSERT INTO `sys_menu` VALUES (2100, 0, '日志管理', 'LOG_MANAGE', 'M', 'log-manage', '/log-manage', '', NULL, NULL, 1, 0, '', 1, 1, '', 'ix:log', 10, 0, '日志管理目录', '2025-01-02 10:00:00', '2025-07-08 14:25:14', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2101, 2100, '操作日志', 'OPERATION_LOG', 'C', 'manage_operation-log', '/manage/operation-log', 'view.manage_operation-log', NULL, NULL, 1, 0, '', 1, 1, 'system:operlog:list', 'ix:log', 1, 0, '操作日志菜单', '2025-01-02 10:00:00', '2025-07-08 14:35:46', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2102, 2100, '登录日志', 'LOGIN_LOG', 'C', 'manage_login-log', '/manage/login-log', 'view.manage_login-log', NULL, NULL, 1, 0, '', 1, 1, 'system:logininfor:list', 'ix:log', 2, 0, '登录日志菜单', '2025-01-02 10:00:00', '2025-07-02 13:58:40', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2103, 2101, '操作查询', 'OPERLOG_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:operlog:query', '', 1, 0, '操作日志查询权限', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2104, 2101, '操作删除', 'OPERLOG_REMOVE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:operlog:remove', '', 2, 0, '操作日志删除权限', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2105, 2101, '日志导出', 'OPERLOG_EXPORT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:operlog:export', '', 3, 0, '操作日志导出权限', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2106, 2101, '详情查看', 'OPERLOG_DETAIL', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:operlog:detail', '', 4, 0, '操作日志详情权限', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2107, 2101, '日志清空', 'OPERLOG_CLEAR', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:operlog:clear', '', 5, 0, '操作日志清空权限', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2108, 2102, '登录查询', 'LOGININFOR_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:logininfor:query', '', 1, 0, '登录日志查询权限', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2109, 2102, '登录删除', 'LOGININFOR_REMOVE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:logininfor:remove', '', 2, 0, '登录日志删除权限', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2110, 2102, '日志导出', 'LOGININFOR_EXPORT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:logininfor:export', '', 3, 0, '登录日志导出权限', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2111, 2102, '账户解锁', 'LOGININFOR_UNLOCK', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:logininfor:unlock', '', 4, 0, '登录日志解锁权限', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2112, 2102, '详情查看', 'LOGININFOR_DETAIL', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:logininfor:detail', '', 5, 0, '登录日志详情权限', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2113, 2102, '日志清空', 'LOGININFOR_CLEAR', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:logininfor:clear', '', 6, 0, '登录日志清空权限', '2025-01-02 10:00:00', '2025-01-02 10:00:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2114, 2100, '接口日志', 'API_LOG', 'C', 'manage_api-log', '/manage/api-log', 'view.manage_api-log', NULL, NULL, 1, 0, '', 1, 1, 'system:apilog:list', 'ix:log', 3, 0, '接口日志菜单', '2026-06-19 09:49:45', '2026-06-19 09:49:45', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2115, 2114, '接口查询', 'APILOG_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:apilog:query', '', 1, 0, '接口日志查询权限', '2026-06-19 09:49:45', '2026-06-19 09:49:45', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2116, 2114, '接口删除', 'APILOG_REMOVE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:apilog:remove', '', 2, 0, '接口日志删除权限', '2026-06-19 09:49:45', '2026-06-19 09:49:45', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2117, 2114, '日志导出', 'APILOG_EXPORT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:apilog:export', '', 3, 0, '接口日志导出权限', '2026-06-19 09:49:45', '2026-06-19 09:49:45', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2118, 2114, '详情查看', 'APILOG_DETAIL', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:apilog:detail', '', 4, 0, '接口日志详情权限', '2026-06-19 09:49:45', '2026-06-19 09:49:45', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (2119, 2114, '日志清空', 'APILOG_CLEAR', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:apilog:clear', '', 5, 0, '接口日志清空权限', '2026-06-19 09:49:45', '2026-06-19 09:49:45', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30201, 302, '文件上传', 'FILE_UPLOAD', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:file:upload', '', 1, 0, '文件上传权限', '2025-07-01 20:04:43', '2025-07-01 20:22:45', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30202, 302, '文件下载', 'FILE_DOWNLOAD', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:file:download', '', 2, 0, '文件下载权限', '2025-07-01 20:04:43', '2025-07-01 20:22:55', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30203, 302, '文件删除', 'FILE_DELETE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:file:delete', '', 3, 0, '文件删除权限', '2025-07-01 20:04:43', '2025-07-01 20:23:06', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30204, 302, '文件预览', 'FILE_PREVIEW', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:file:preview', '', 4, 0, '文件预览权限', '2025-07-01 20:04:43', '2025-07-01 20:23:15', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30301, 303, '配置新增', 'OSS_COMFIG_ADD', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:ossConfig:add', '', 1, 0, 'OSS配置新增权限', '2025-07-01 20:04:43', '2025-07-01 20:23:29', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30302, 303, '配置编辑', 'OSS_COMFIG_EDIT', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:ossConfig:edit', '', 2, 0, 'OSS配置编辑权限', '2025-07-01 20:04:43', '2025-07-01 20:24:13', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30303, 303, '配置删除', 'OSS_COMFIG_REMOVE', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:ossConfig:remove', '', 3, 0, 'OSS配置删除权限', '2025-07-01 20:04:43', '2025-07-01 20:24:05', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30304, 303, '配置查询', 'OSS_COMFIG_QUERY', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:ossConfig:query', '', 4, 0, 'OSS配置查询权限', '2025-07-01 20:04:43', '2025-07-01 20:24:00', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30305, 303, '配置测试', 'OSS_COMFIG_TEST', 'F', '', '', '', NULL, NULL, 1, 0, '', 1, 1, 'system:ossConfig:test', '', 5, 0, 'OSS配置测试权限', '2025-07-01 20:04:43', '2025-07-01 20:23:54', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30306, 0, '组织管理', 'org', 'M', 'org', '/org', '', '', NULL, 1, 0, '', 1, 1, '', 'eos-icons:organization-outlined', 3, 0, NULL, '2025-07-03 15:46:07', '2025-07-08 14:22:46', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30307, 0, '系统运维', 'maintenance', 'M', 'maintenance', '/maintenance', '', '', NULL, 0, 0, '', 1, 1, '', 'pepicons-pencil:monitor', 0, 0, NULL, '2025-07-03 15:59:01', '2025-07-08 14:26:17', 1, NULL, 1, '2025-07-08 11:50:10');
INSERT INTO `sys_menu` VALUES (30308, 2, '连接监控', 'mysqlconn', 'C', 'mysqlconn', 'http://localhost:8080/api/druid/index.html', '', 'http://localhost:8080/api/druid/index.html', NULL, 0, 0, '', 1, 1, '', 'ic:outline-monitor-heart', 0, 0, NULL, '2025-07-03 16:01:20', '2026-06-19 09:25:35', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30309, 2, '接口文档', 'apidoc', 'C', 'apidoc', 'http://localhost:8080/api/doc.html', '', 'http://localhost:8080/api/doc.html', NULL, 0, 0, '', 1, 1, '', 'mingcute:doc-line', 0, 0, NULL, '2025-07-03 16:01:20', '2026-06-19 09:25:35', 1, 1, 0, NULL);
INSERT INTO `sys_menu` VALUES (30310, 0, '官网网站', 'website', 'C', 'website', 'https://www.marsadmin.cn/', '', 'https://www.marsadmin.cn/', NULL, 0, 0, '', 1, 1, '', 'hugeicons:office', 100, 0, NULL, '2025-07-03 16:01:20', '2026-06-19 09:17:26', 1, 1, 1, '2026-06-19 09:17:26');
INSERT INTO `sys_menu` VALUES (30311, 0, '官网文档', 'websitedoc', 'C', 'websitedoc', 'https://docs.marsadmin.cn/', '', 'https://docs.marsadmin.cn/', NULL, 0, 0, '', 1, 1, '', 'solar:route-linear', 200, 0, NULL, '2025-07-03 16:01:20', '2026-06-19 09:17:27', 1, 1, 1, '2026-06-19 09:17:27');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '模块标题',
  `business_type` int(11) NULL DEFAULT 0 COMMENT '业务类型：0-其它，1-新增，2-修改，3-删除',
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '请求方式',
  `operator_type` int(11) NULL DEFAULT 0 COMMENT '操作类别：0-其它，1-后台用户，2-手机端用户',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '返回参数',
  `status` int(11) NULL DEFAULT 0 COMMENT '操作状态：0-正常，1-异常',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  `cost_time` bigint(20) NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_business_type`(`business_type` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_oper_time`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 59 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '操作日志记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (1, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":2,\"fileName\":\"b5f0f4fbb41c489fa1799c50db6247de.jpg\",\"originalName\":\"img_v3_02mm_6eaf2ac0-71ba-43ed-a56f-3913e28ab79g.jpg\",\"fileSuffix\":\"jpg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/03/b5f0f4fbb41c489fa1799c50db6247de.jpg\",\"size\":100276,\"filePath\":\"upload/2025/07/03/b5f0f4fbb41c489fa1799c50db6247de.jpg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1751521465056,\"error\":false,\"success\":true}', 0, NULL, '2025-07-03 13:44:25', 4);
INSERT INTO `sys_oper_log` VALUES (2, '菜单管理', 1, 'com.mars.admin.modules.system.controller.SysMenuController.save()', 'POST', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":null,\"parentId\":0,\"menuName\":\"组织管理\",\"menuCode\":\"org\",\"menuType\":\"M\",\"routeName\":\"org\",\"routePath\":\"/org\",\"component\":\"\",\"redirect\":\"\",\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":null,\"remark\":null,\"children\":null,\"parentName\":null}} | 描述: 新增菜单：#{#entity.menuName}', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751528390583,\"error\":true,\"success\":false}', 0, NULL, '2025-07-03 15:39:50', 8);
INSERT INTO `sys_oper_log` VALUES (3, '菜单管理', 1, 'com.mars.admin.modules.system.controller.SysMenuController.save()', 'POST', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":null,\"parentId\":0,\"menuName\":\"组织管理\",\"menuCode\":\"org\",\"menuType\":\"M\",\"routeName\":\"org\",\"routePath\":\"/org\",\"component\":\"\",\"redirect\":\"\",\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":null,\"remark\":null,\"children\":null,\"parentName\":null}} | 描述: 新增菜单：#{#entity.menuName}', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751528443748,\"error\":true,\"success\":false}', 0, NULL, '2025-07-03 15:40:43', 4);
INSERT INTO `sys_oper_log` VALUES (4, '菜单管理', 1, 'com.mars.admin.modules.system.controller.SysMenuController.save()', 'POST', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":null,\"parentId\":0,\"menuName\":\"组织管理\",\"menuCode\":\"org\",\"menuType\":\"M\",\"routeName\":\"org\",\"routePath\":\"/org\",\"component\":\"\",\"redirect\":\"\",\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":null,\"remark\":null,\"children\":null,\"parentName\":null}} | 描述: 新增菜单：#{#entity.menuName}', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751528463888,\"error\":true,\"success\":false}', 0, NULL, '2025-07-03 15:41:03', 7);
INSERT INTO `sys_oper_log` VALUES (5, '菜单管理', 1, 'com.mars.admin.modules.system.controller.SysMenuController.save()', 'POST', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":null,\"parentId\":0,\"menuName\":\"组织管理\",\"menuCode\":\"org\",\"menuType\":\"M\",\"routeName\":\"org\",\"routePath\":\"/org\",\"component\":\"\",\"redirect\":\"\",\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":null,\"remark\":null,\"children\":null,\"parentName\":null}} | 描述: 新增菜单', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751528536572,\"success\":false,\"error\":true}', 0, NULL, '2025-07-03 15:42:16', 25);
INSERT INTO `sys_oper_log` VALUES (6, '菜单管理', 1, 'com.mars.admin.modules.system.controller.SysMenuController.save()', 'POST', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":null,\"parentId\":0,\"menuName\":\"组织管理\",\"menuCode\":\"org\",\"menuType\":\"M\",\"routeName\":\"org\",\"routePath\":\"/org\",\"component\":\"\",\"redirect\":\"\",\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":null,\"remark\":null,\"children\":null,\"parentName\":null}} | 描述: 新增菜单', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751528571399,\"success\":false,\"error\":true}', 0, NULL, '2025-07-03 15:42:51', 6);
INSERT INTO `sys_oper_log` VALUES (7, '菜单管理', 1, 'com.mars.admin.modules.system.controller.SysMenuController.save()', 'POST', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":null,\"parentId\":0,\"menuName\":\"组织管理\",\"menuCode\":\"org\",\"menuType\":\"M\",\"routeName\":\"org\",\"routePath\":\"/org\",\"component\":\"\",\"redirect\":\"\",\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":null,\"remark\":null,\"children\":null,\"parentName\":null}} | 描述: 新增菜单', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751528584345,\"success\":false,\"error\":true}', 0, NULL, '2025-07-03 15:43:04', 4);
INSERT INTO `sys_oper_log` VALUES (8, '菜单管理', 1, 'com.mars.admin.modules.system.controller.SysMenuController.save()', 'POST', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":null,\"parentId\":0,\"menuName\":\"组织管理\",\"menuCode\":\"org\",\"menuType\":\"M\",\"routeName\":\"org\",\"routePath\":\"/org\",\"component\":\"\",\"redirect\":\"\",\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":null,\"remark\":null,\"children\":null,\"parentName\":null}} | 描述: 新增菜单', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751528716211,\"success\":false,\"error\":true}', 0, NULL, '2025-07-03 15:45:16', 5);
INSERT INTO `sys_oper_log` VALUES (9, '菜单管理', 1, 'com.mars.admin.modules.system.controller.SysMenuController.save()', 'POST', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-07-03 15:46:07\",\"updateTime\":null,\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":30306,\"parentId\":0,\"menuName\":\"组织管理\",\"menuCode\":\"org\",\"menuType\":\"M\",\"routeName\":\"org\",\"routePath\":\"/org\",\"component\":\"\",\"redirect\":\"\",\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":null,\"remark\":null,\"children\":null,\"parentName\":null}} | 描述: 新增菜单', '{\"code\":200,\"message\":\"新增成功\",\"data\":null,\"timestamp\":1751528767435,\"error\":false,\"success\":true}', 0, NULL, '2025-07-03 15:46:07', 26);
INSERT INTO `sys_oper_log` VALUES (10, '菜单管理', 2, 'com.mars.admin.modules.system.controller.SysMenuController.update()', 'PUT', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-07-03 15:46:42\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":103,\"parentId\":30306,\"menuName\":\"部门管理\",\"menuCode\":\"DEPT_MANAGE\",\"menuType\":\"C\",\"routeName\":\"manage_dept\",\"routePath\":\"/manage/dept\",\"component\":\"view.manage_dept\",\"redirect\":null,\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"system:dept:list\",\"icon\":\"tree\",\"orderNum\":4,\"isSystem\":1,\"remark\":null,\"children\":[],\"parentName\":null}} | 描述: 修改菜单', '{\"code\":200,\"message\":\"修改成功\",\"data\":null,\"timestamp\":1751528802228,\"error\":false,\"success\":true}', 0, NULL, '2025-07-03 15:46:42', 4);
INSERT INTO `sys_oper_log` VALUES (11, '菜单管理', 2, 'com.mars.admin.modules.system.controller.SysMenuController.update()', 'PUT', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-07-03 15:46:58\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":104,\"parentId\":30306,\"menuName\":\"岗位管理\",\"menuCode\":\"POST_MANAGE\",\"menuType\":\"C\",\"routeName\":\"manage_post\",\"routePath\":\"/manage/post\",\"component\":\"view.manage_post\",\"redirect\":null,\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"system:post:list\",\"icon\":\"post\",\"orderNum\":5,\"isSystem\":1,\"remark\":null,\"children\":[],\"parentName\":null}} | 描述: 修改菜单', '{\"code\":200,\"message\":\"修改成功\",\"data\":null,\"timestamp\":1751528818389,\"error\":false,\"success\":true}', 0, NULL, '2025-07-03 15:46:58', 3);
INSERT INTO `sys_oper_log` VALUES (12, '角色管理', 4, 'com.mars.admin.modules.system.controller.SysRoleController.authMenu()', 'PUT', 1, 'admin', '未知部门', '/system/role/authMenu', '127.0.0.1', NULL, '{\"role\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":1,\"roleName\":null,\"roleCode\":null,\"roleKey\":null,\"roleSort\":null,\"dataScope\":null,\"menuCheckStrictly\":null,\"deptCheckStrictly\":null,\"status\":null,\"isSystem\":null,\"description\":null,\"remark\":null,\"menus\":null,\"depts\":null,\"menuIds\":[1016,2,3,105,106,1000,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1070,1071,1072,1080,1081,1082,1083,1084,30201,30202,30203,30204,30301,30302,30303,30304,30305,100,101,102,107,108,302,303,1018,1017,1,301],\"deptIds\":null}} | 描述: 分配角色菜单权限，角色ID：#{#role.id}', '{\"code\":200,\"message\":\"操作成功\",\"data\":null,\"timestamp\":1751528860862,\"error\":false,\"success\":true}', 0, NULL, '2025-07-03 15:47:40', 4);
INSERT INTO `sys_oper_log` VALUES (13, '角色管理', 4, 'com.mars.admin.modules.system.controller.SysRoleController.authMenu()', 'PUT', 1, 'admin', '未知部门', '/system/role/authMenu', '127.0.0.1', NULL, '{\"role\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":1,\"roleName\":null,\"roleCode\":null,\"roleKey\":null,\"roleSort\":null,\"dataScope\":null,\"menuCheckStrictly\":null,\"deptCheckStrictly\":null,\"status\":null,\"isSystem\":null,\"description\":null,\"remark\":null,\"menus\":null,\"depts\":null,\"menuIds\":[1016,2,3,105,106,1000,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1070,1071,1072,1080,1081,1082,1083,1084,30201,30202,30203,30204,30301,30302,30303,30304,30305,100,101,102,107,108,302,303,1018,1017,1,301,30306,103,104],\"deptIds\":null}} | 描述: 分配角色菜单权限，角色ID：#{#role.id}', '{\"code\":200,\"message\":\"操作成功\",\"data\":null,\"timestamp\":1751528866704,\"error\":false,\"success\":true}', 0, NULL, '2025-07-03 15:47:46', 5);
INSERT INTO `sys_oper_log` VALUES (14, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":500,\"message\":\"上传失败: 本地文件上传失败: java.io.FileNotFoundException: C:\\\\Users\\\\qiu_m\\\\AppData\\\\Local\\\\Temp\\\\tomcat.8080.5746850484025418959\\\\work\\\\Tomcat\\\\localhost\\\\ROOT\\\\.\\\\upload\\\\upload\\\\2025\\\\07\\\\04\\\\cbcb6a91fb7b43fb83df4f03c0a688e5.jpeg (系统找不到指定的路径。)\",\"data\":null,\"timestamp\":1751598147896,\"error\":true,\"success\":false}', 0, NULL, '2025-07-04 11:02:27', 5);
INSERT INTO `sys_oper_log` VALUES (15, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":3,\"fileName\":\"55afdcc5602c458ea03a22a2bc55bf16.jpeg\",\"originalName\":\"头像.jpeg\",\"fileSuffix\":\"jpeg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/04/55afdcc5602c458ea03a22a2bc55bf16.jpeg\",\"size\":8838,\"filePath\":\"upload/2025/07/04/55afdcc5602c458ea03a22a2bc55bf16.jpeg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1751598273145,\"error\":false,\"success\":true}', 0, NULL, '2025-07-04 11:04:33', 2);
INSERT INTO `sys_oper_log` VALUES (16, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":4,\"fileName\":\"ce27368b3efa4c1d81c0dc8c49ea8f89.jpg\",\"originalName\":\"Bears.jpg\",\"fileSuffix\":\"jpg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/04/ce27368b3efa4c1d81c0dc8c49ea8f89.jpg\",\"size\":123500,\"filePath\":\"upload/2025/07/04/ce27368b3efa4c1d81c0dc8c49ea8f89.jpg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1751599113397,\"error\":false,\"success\":true}', 0, NULL, '2025-07-04 11:18:33', 0);
INSERT INTO `sys_oper_log` VALUES (17, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":5,\"fileName\":\"7af03b4667b14d4ba3f274a194365c19.jpeg\",\"originalName\":\"头像.jpeg\",\"fileSuffix\":\"jpeg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/04/7af03b4667b14d4ba3f274a194365c19.jpeg\",\"size\":8838,\"filePath\":\"upload/2025/07/04/7af03b4667b14d4ba3f274a194365c19.jpeg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1751599120842,\"error\":false,\"success\":true}', 0, NULL, '2025-07-04 11:18:40', 1);
INSERT INTO `sys_oper_log` VALUES (18, '角色管理', 4, 'com.mars.admin.modules.system.controller.SysRoleController.authMenu()', 'PUT', 1, 'admin', '未知部门', '/system/role/authMenu', '127.0.0.1', NULL, '{\"role\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":1,\"roleName\":null,\"roleCode\":null,\"roleKey\":null,\"roleSort\":null,\"dataScope\":null,\"menuCheckStrictly\":null,\"deptCheckStrictly\":null,\"status\":null,\"isSystem\":null,\"description\":null,\"remark\":null,\"menus\":null,\"depts\":null,\"menuIds\":[1016,2,3,105,106,1000,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1070,1071,1072,1080,1081,1082,1083,1084,30201,30202,30203,30204,30301,30302,30303,30304,30305,100,101,102,107,108,302,303,1018,1017,1,301],\"deptIds\":null}} | 描述: 分配角色菜单权限，角色ID：#{#role.id}', '{\"code\":200,\"message\":\"操作成功\",\"data\":null,\"timestamp\":1751608646198,\"error\":false,\"success\":true}', 0, NULL, '2025-07-04 13:57:26', 11);
INSERT INTO `sys_oper_log` VALUES (19, '角色管理', 4, 'com.mars.admin.modules.system.controller.SysRoleController.authMenu()', 'PUT', 1, 'admin', '未知部门', '/system/role/authMenu', '127.0.0.1', NULL, '{\"role\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":1,\"roleName\":null,\"roleCode\":null,\"roleKey\":null,\"roleSort\":null,\"dataScope\":null,\"menuCheckStrictly\":null,\"deptCheckStrictly\":null,\"status\":null,\"isSystem\":null,\"description\":null,\"remark\":null,\"menus\":null,\"depts\":null,\"menuIds\":[1016,2,3,105,106,1000,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1070,1071,1072,1080,1081,1082,1083,1084,30201,30202,30203,30204,30301,30302,30303,30304,30305,100,101,102,107,108,302,303,1018,1017,1,301,30306,103,104],\"deptIds\":null}} | 描述: 分配角色菜单权限，角色ID：#{#role.id}', '{\"code\":200,\"message\":\"操作成功\",\"data\":null,\"timestamp\":1751608998327,\"error\":false,\"success\":true}', 0, NULL, '2025-07-04 14:03:18', 11);
INSERT INTO `sys_oper_log` VALUES (20, '角色管理', 4, 'com.mars.admin.modules.system.controller.SysRoleController.authMenu()', 'PUT', 1, 'admin', '未知部门', '/system/role/authMenu', '127.0.0.1', NULL, '{\"role\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":1,\"roleName\":null,\"roleCode\":null,\"roleKey\":null,\"roleSort\":null,\"dataScope\":null,\"menuCheckStrictly\":null,\"deptCheckStrictly\":null,\"status\":null,\"isSystem\":null,\"description\":null,\"remark\":null,\"menus\":null,\"depts\":null,\"menuIds\":[1016,2,3,105,106,1000,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,30201,30202,30203,30204,30301,30302,30303,30304,30305,103,104,100,101,102,302,303,1018,1017,30306,301,1],\"deptIds\":null}} | 描述: 分配角色菜单权限，角色ID：#{#role.id}', '{\"code\":200,\"message\":\"操作成功\",\"data\":null,\"timestamp\":1751609016094,\"error\":false,\"success\":true}', 0, NULL, '2025-07-04 14:03:36', 4);
INSERT INTO `sys_oper_log` VALUES (21, '角色管理', 4, 'com.mars.admin.modules.system.controller.SysRoleController.authMenu()', 'PUT', 1, 'admin', '未知部门', '/system/role/authMenu', '127.0.0.1', NULL, '{\"role\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":1,\"roleName\":null,\"roleCode\":null,\"roleKey\":null,\"roleSort\":null,\"dataScope\":null,\"menuCheckStrictly\":null,\"deptCheckStrictly\":null,\"status\":null,\"isSystem\":null,\"description\":null,\"remark\":null,\"menus\":null,\"depts\":null,\"menuIds\":[1016,2,3,105,106,1000,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,30201,30202,30203,30204,30301,30302,30303,30304,30305,103,104,100,101,102,302,303,1018,1017,30306,301,107,1070,1071,1072,108,1080,1081,1082,1083,1084,1],\"deptIds\":null}} | 描述: 分配角色菜单权限，角色ID：#{#role.id}', '{\"code\":200,\"message\":\"操作成功\",\"data\":null,\"timestamp\":1751609021265,\"error\":false,\"success\":true}', 0, NULL, '2025-07-04 14:03:41', 6);
INSERT INTO `sys_oper_log` VALUES (22, '角色管理', 4, 'com.mars.admin.modules.system.controller.SysRoleController.authMenu()', 'PUT', 1, 'admin', '未知部门', '/system/role/authMenu', '127.0.0.1', NULL, '{\"role\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":1,\"roleName\":null,\"roleCode\":null,\"roleKey\":null,\"roleSort\":null,\"dataScope\":null,\"menuCheckStrictly\":null,\"deptCheckStrictly\":null,\"status\":null,\"isSystem\":null,\"description\":null,\"remark\":null,\"menus\":null,\"depts\":null,\"menuIds\":[1016,3,105,106,1000,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1070,1071,1072,1080,1081,1082,1083,1084,30201,30202,30203,30204,30301,30302,30303,30304,30305,103,104,100,101,102,107,108,302,303,1018,1017,30306,1,301,2,109],\"deptIds\":null}} | 描述: 分配角色菜单权限，角色ID：#{#role.id}', '{\"code\":200,\"message\":\"操作成功\",\"data\":null,\"timestamp\":1751611721309,\"error\":false,\"success\":true}', 0, NULL, '2025-07-04 14:48:41', 6);
INSERT INTO `sys_oper_log` VALUES (23, '角色管理', 4, 'com.mars.admin.modules.system.controller.SysRoleController.authMenu()', 'PUT', 1, 'admin', '未知部门', '/system/role/authMenu', '127.0.0.1', NULL, '{\"role\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":null,\"deleteTime\":null,\"id\":1,\"roleName\":null,\"roleCode\":null,\"roleKey\":null,\"roleSort\":null,\"dataScope\":null,\"menuCheckStrictly\":null,\"deptCheckStrictly\":null,\"status\":null,\"isSystem\":null,\"description\":null,\"remark\":null,\"menus\":null,\"depts\":null,\"menuIds\":[1016,3,105,106,109,1000,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1070,1071,1072,1080,1081,1082,1083,1084,30201,30202,30203,30204,30301,30302,30303,30304,30305,103,104,30308,100,101,102,107,108,302,303,1018,1017,30306,1,2,301,30307,2100,2101,2102,2103,2104,2105,2106,2107,2108,2109,2110,2111,2112,2113],\"deptIds\":null}} | 描述: 分配角色菜单权限，角色ID：#{#role.id}', '{\"code\":200,\"message\":\"操作成功\",\"data\":null,\"timestamp\":1751945608256,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 11:33:28', 9);
INSERT INTO `sys_oper_log` VALUES (24, '角色管理', 2, 'com.mars.admin.modules.system.controller.SysRoleController.update()', 'PUT', 1, 'admin', '未知部门', '/system/role', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":null,\"updateTime\":\"2025-07-08 11:33:30\",\"createBy\":null,\"updateBy\":1,\"isDeleted\":null,\"deleteTime\":null,\"id\":1,\"roleName\":\"超级管理员\",\"roleCode\":\"SUPER_ADMIN\",\"roleKey\":\"admin\",\"roleSort\":1,\"dataScope\":1,\"menuCheckStrictly\":1,\"deptCheckStrictly\":1,\"status\":1,\"isSystem\":null,\"description\":\"超级管理员\",\"remark\":\"\",\"menus\":null,\"depts\":null,\"menuIds\":null,\"deptIds\":null}} | 描述: 修改角色：#{#entity.roleName}', '{\"code\":200,\"message\":\"修改成功\",\"data\":null,\"timestamp\":1751945610581,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 11:33:30', 5);
INSERT INTO `sys_oper_log` VALUES (25, '菜单管理', 2, 'com.mars.admin.modules.system.controller.SysMenuController.update()', 'PUT', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-07-03 16:01:20\",\"updateTime\":\"2025-07-04 16:53:55\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":30308,\"parentId\":2,\"menuName\":\"连接监控\",\"menuCode\":\"mysqlconn\",\"menuType\":\"C\",\"routeName\":\"mysqlconn\",\"routePath\":\"/mysqlconn\",\"component\":\"\",\"redirect\":\"http://localhost:8080/druid/index.html\",\"queryParam\":null,\"isFrame\":0,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":0,\"remark\":null,\"children\":[],\"parentName\":null}} | 描述: 修改菜单：#{#entity.menuName}', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751945845824,\"error\":true,\"success\":false}', 0, NULL, '2025-07-08 11:37:25', 5);
INSERT INTO `sys_oper_log` VALUES (26, '菜单管理', 2, 'com.mars.admin.modules.system.controller.SysMenuController.update()', 'PUT', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-07-03 16:01:20\",\"updateTime\":\"2025-07-04 16:53:55\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":30308,\"parentId\":2,\"menuName\":\"连接监控\",\"menuCode\":\"mysqlconn\",\"menuType\":\"C\",\"routeName\":\"mysqlconn\",\"routePath\":\"/mysqlconn\",\"component\":\"\",\"redirect\":\"http://localhost:8080/druid/index.html\",\"queryParam\":null,\"isFrame\":0,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":0,\"remark\":null,\"children\":[],\"parentName\":null}} | 描述: 修改菜单', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751945935683,\"error\":true,\"success\":false}', 0, NULL, '2025-07-08 11:38:55', 31);
INSERT INTO `sys_oper_log` VALUES (27, '菜单管理', 2, 'com.mars.admin.modules.system.controller.SysMenuController.update()', 'PUT', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-07-03 16:01:20\",\"updateTime\":\"2025-07-04 16:53:55\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":30308,\"parentId\":2,\"menuName\":\"连接监控\",\"menuCode\":\"mysqlconn\",\"menuType\":\"C\",\"routeName\":\"mysqlconn\",\"routePath\":\"/mysqlconn\",\"component\":\"\",\"redirect\":\"http://localhost:8080/druid/index.html\",\"queryParam\":null,\"isFrame\":0,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":0,\"remark\":null,\"children\":[],\"parentName\":null}} | 描述: 修改菜单', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751946342949,\"error\":true,\"success\":false}', 0, NULL, '2025-07-08 11:45:43', 32);
INSERT INTO `sys_oper_log` VALUES (28, '菜单管理', 2, 'com.mars.admin.modules.system.controller.SysMenuController.update()', 'PUT', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-07-03 16:01:20\",\"updateTime\":\"2025-07-04 16:53:55\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":30308,\"parentId\":2,\"menuName\":\"连接监控\",\"menuCode\":\"mysqlconn\",\"menuType\":\"C\",\"routeName\":\"mysqlconn\",\"routePath\":\"/mysqlconn\",\"component\":\"\",\"redirect\":\"http://localhost:8080/druid/index.html\",\"queryParam\":null,\"isFrame\":0,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":0,\"remark\":null,\"children\":[],\"parentName\":null}} | 描述: 修改菜单', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751946368712,\"error\":true,\"success\":false}', 0, NULL, '2025-07-08 11:46:08', 7);
INSERT INTO `sys_oper_log` VALUES (29, '菜单管理', 2, 'com.mars.admin.modules.system.controller.SysMenuController.update()', 'PUT', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-07-03 16:01:20\",\"updateTime\":\"2025-07-04 16:53:55\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":30308,\"parentId\":2,\"menuName\":\"连接监控\",\"menuCode\":\"mysqlconn\",\"menuType\":\"C\",\"routeName\":\"mysqlconn\",\"routePath\":\"/mysqlconn\",\"component\":\"\",\"redirect\":\"http://localhost:8080/druid/index.html\",\"queryParam\":null,\"isFrame\":0,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":0,\"remark\":null,\"children\":[],\"parentName\":null}} | 描述: 修改菜单', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751946433654,\"error\":true,\"success\":false}', 0, NULL, '2025-07-08 11:47:13', 7);
INSERT INTO `sys_oper_log` VALUES (30, '菜单管理', 2, 'com.mars.admin.modules.system.controller.SysMenuController.update()', 'PUT', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-07-03 16:01:20\",\"updateTime\":\"2025-07-04 16:53:55\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":30308,\"parentId\":2,\"menuName\":\"连接监控\",\"menuCode\":\"mysqlconn\",\"menuType\":\"C\",\"routeName\":\"mysqlconn\",\"routePath\":\"/mysqlconn\",\"component\":\"\",\"redirect\":\"http://localhost:8080/druid/index.html\",\"queryParam\":null,\"isFrame\":0,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":0,\"remark\":null,\"children\":[],\"parentName\":null}} | 描述: 修改菜单', '{\"code\":500,\"message\":\"权限标识已存在，请重新输入\",\"data\":null,\"timestamp\":1751946526468,\"error\":true,\"success\":false}', 0, NULL, '2025-07-08 11:48:46', 9);
INSERT INTO `sys_oper_log` VALUES (31, '菜单管理', 2, 'com.mars.admin.modules.system.controller.SysMenuController.update()', 'PUT', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-07-03 16:01:20\",\"updateTime\":\"2025-07-08 11:49:54\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":30308,\"parentId\":2,\"menuName\":\"连接监控\",\"menuCode\":\"mysqlconn\",\"menuType\":\"C\",\"routeName\":\"mysqlconn\",\"routePath\":\"/mysqlconn\",\"component\":\"\",\"redirect\":\"http://localhost:8080/druid/index.html\",\"queryParam\":null,\"isFrame\":0,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":0,\"isSystem\":0,\"remark\":null,\"children\":[],\"parentName\":null}} | 描述: 修改菜单', '{\"code\":200,\"message\":\"修改成功\",\"data\":null,\"timestamp\":1751946594489,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 11:49:54', 47);
INSERT INTO `sys_oper_log` VALUES (32, '菜单管理', 3, 'com.mars.admin.modules.system.controller.SysMenuController.deleteById()', 'DELETE', 1, 'admin', '未知部门', '/system/menu/30307', '127.0.0.1', NULL, '{\"id\":30307} | 描述: 删除菜单', '{\"code\":200,\"message\":\"删除成功\",\"data\":null,\"timestamp\":1751946610859,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 11:50:10', 12);
INSERT INTO `sys_oper_log` VALUES (33, '菜单管理', 2, 'com.mars.admin.modules.system.controller.SysMenuController.update()', 'PUT', 1, 'admin', '未知部门', '/system/menu', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-07-03 15:46:07\",\"updateTime\":\"2025-07-08 12:00:33\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":30306,\"parentId\":0,\"menuName\":\"组织管理\",\"menuCode\":\"org\",\"menuType\":\"M\",\"routeName\":\"org\",\"routePath\":\"/org\",\"component\":\"\",\"redirect\":\"\",\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"\",\"icon\":\"\",\"orderNum\":3,\"isSystem\":0,\"remark\":null,\"children\":[{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-07-03 15:46:42\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":103,\"parentId\":30306,\"menuName\":\"部门管理\",\"menuCode\":\"DEPT_MANAGE\",\"menuType\":\"C\",\"routeName\":\"manage_dept\",\"routePath\":\"/manage/dept\",\"component\":\"view.manage_dept\",\"redirect\":null,\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"system:dept:list\",\"icon\":\"tree\",\"orderNum\":4,\"isSystem\":1,\"remark\":null,\"children\":[],\"parentName\":null},{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-07-03 15:46:58\",\"createBy\":1,\"updateBy\":1,\"isDeleted\":0,\"deleteTime\":null,\"id\":104,\"parentId\":30306,\"menuName\":\"岗位管理\",\"menuCode\":\"POST_MANAGE\",\"menuType\":\"C\",\"routeName\":\"manage_post\",\"routePath\":\"/manage/post\",\"component\":\"view.manage_post\",\"redirect\":null,\"queryParam\":null,\"isFrame\":1,\"isCache\":0,\"menuTypeFlag\":\"\",\"visible\":1,\"status\":1,\"perms\":\"system:post:list\",\"icon\":\"post\",\"orderNum\":5,\"isSystem\":1,\"remark\":null,\"children\":[],\"parentName\":null}],\"parentName\":null}} | 描述: 修改菜单', '{\"code\":200,\"message\":\"修改成功\",\"data\":null,\"timestamp\":1751947233286,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 12:00:33', 8);
INSERT INTO `sys_oper_log` VALUES (34, '字典管理', 1, 'com.mars.admin.modules.system.controller.SysDictController.addDictType()', 'POST', 1, 'admin', '未知部门', '/system/dict/type', '127.0.0.1', NULL, '{\"dictType\":{\"createTime\":\"2025-06-25 16:34:16\",\"updateTime\":\"2025-06-25 16:34:16\",\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":7,\"dictName\":\"测试\",\"dictType\":\"test\",\"status\":1,\"remark\":\"\",\"dictDataList\":null}} | 描述: 新增字典类型：#{#dictType.dictName}', '{\"code\":200,\"message\":\"新增成功\",\"data\":null,\"timestamp\":1751954069747,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 13:54:29', 8);
INSERT INTO `sys_oper_log` VALUES (35, '字典管理', 1, 'com.mars.admin.modules.system.controller.SysDictController.addDictData()', 'POST', 1, 'admin', '未知部门', '/system/dict/data', '127.0.0.1', NULL, '{\"dictData\":{\"createTime\":null,\"updateTime\":null,\"createBy\":null,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":10,\"dictSort\":0,\"dictLabel\":\"1\",\"dictValue\":\"1\",\"dictType\":\"test\",\"cssClass\":\"\",\"listClass\":\"\",\"isDefault\":\"N\",\"status\":1,\"remark\":\"\"}} | 描述: 新增字典数据：#{#dictData.dictLabel}', '{\"code\":200,\"message\":\"新增成功\",\"data\":null,\"timestamp\":1751954077136,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 13:54:37', 4);
INSERT INTO `sys_oper_log` VALUES (36, '字典管理', 3, 'com.mars.admin.modules.system.controller.SysDictController.deleteDictData()', 'DELETE', 1, 'admin', '未知部门', '/system/dict/data/10', '127.0.0.1', NULL, '{\"id\":10} | 描述: 删除字典数据，ID：#{#id}', '{\"code\":200,\"message\":\"删除成功\",\"data\":null,\"timestamp\":1751954081137,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 13:54:41', 3);
INSERT INTO `sys_oper_log` VALUES (37, '字典管理', 3, 'com.mars.admin.modules.system.controller.SysDictController.deleteDictType()', 'DELETE', 1, 'admin', '未知部门', '/system/dict/type/7', '127.0.0.1', NULL, '{\"id\":7} | 描述: 删除字典类型，ID：#{#id}', '{\"code\":200,\"message\":\"删除成功\",\"data\":null,\"timestamp\":1751954084481,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 13:54:44', 2);
INSERT INTO `sys_oper_log` VALUES (38, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":6,\"fileName\":\"fdebb9be36184ceaa0bebf3c49f63b00.jpg\",\"originalName\":\"sex.jpg\",\"fileSuffix\":\"jpg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/08/fdebb9be36184ceaa0bebf3c49f63b00.jpg\",\"size\":39854,\"filePath\":\"upload/2025/07/08/fdebb9be36184ceaa0bebf3c49f63b00.jpg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1751954170967,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 13:56:10', 2);
INSERT INTO `sys_oper_log` VALUES (39, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":500,\"message\":\"上传失败: 本地文件上传失败: java.io.FileNotFoundException: C:\\\\Users\\\\Administrator\\\\AppData\\\\Local\\\\Temp\\\\tomcat.8080.12348213868114401789\\\\work\\\\Tomcat\\\\localhost\\\\ROOT\\\\.\\\\upload\\\\upload\\\\2025\\\\07\\\\08\\\\88b29180328c444a82d466b2415091c5.jpg (系统找不到指定的路径。)\",\"data\":null,\"timestamp\":1751954328977,\"error\":true,\"success\":false}', 0, NULL, '2025-07-08 13:58:48', 1);
INSERT INTO `sys_oper_log` VALUES (40, '文件管理', 3, 'com.mars.admin.modules.base.controller.FileUploadController.delete()', 'DELETE', 1, 'admin', '未知部门', '/file/6', '127.0.0.1', NULL, '{\"id\":6} | 描述: 删除文件，文件ID：#{#id}', '{\"code\":200,\"message\":\"操作成功\",\"data\":null,\"timestamp\":1751954334745,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 13:58:54', 4);
INSERT INTO `sys_oper_log` VALUES (41, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":500,\"message\":\"上传失败: 本地文件上传失败: java.io.FileNotFoundException: C:\\\\Users\\\\Administrator\\\\AppData\\\\Local\\\\Temp\\\\tomcat.8080.12348213868114401789\\\\work\\\\Tomcat\\\\localhost\\\\ROOT\\\\.\\\\upload\\\\upload\\\\2025\\\\07\\\\08\\\\b3c108b13c524d07957c8b9c4fc8c301.jpg (系统找不到指定的路径。)\",\"data\":null,\"timestamp\":1751954340921,\"error\":true,\"success\":false}', 0, NULL, '2025-07-08 13:59:00', 0);
INSERT INTO `sys_oper_log` VALUES (42, '菜单管理', 3, 'com.mars.admin.modules.system.controller.SysMenuController.deleteById()', 'DELETE', 1, 'admin', '未知部门', '/system/menu/3', '127.0.0.1', NULL, '{\"id\":3} | 描述: 删除菜单', '{\"code\":200,\"message\":\"删除成功\",\"data\":null,\"timestamp\":1751954391504,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 13:59:51', 2);
INSERT INTO `sys_oper_log` VALUES (43, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":7,\"fileName\":\"3098111a10b340d79926b877bedbb8ea.jpg\",\"originalName\":\"img_v3_02mm_6eaf2ac0-71ba-43ed-a56f-3913e28ab79g.jpg\",\"fileSuffix\":\"jpg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/08/3098111a10b340d79926b877bedbb8ea.jpg\",\"size\":100276,\"filePath\":\"upload/2025/07/08/3098111a10b340d79926b877bedbb8ea.jpg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1751961344340,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 15:55:44', 6);
INSERT INTO `sys_oper_log` VALUES (44, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":8,\"fileName\":\"05d75ad7b8aa400183ea2712293ca9c4.jpg\",\"originalName\":\"profile.jpg\",\"fileSuffix\":\"jpg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/08/05d75ad7b8aa400183ea2712293ca9c4.jpg\",\"size\":93672,\"filePath\":\"upload/2025/07/08/05d75ad7b8aa400183ea2712293ca9c4.jpg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1751961386577,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 15:56:26', 0);
INSERT INTO `sys_oper_log` VALUES (45, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":9,\"fileName\":\"6a6007c5eea44aca847344b0ea689c36.jpg\",\"originalName\":\"profile.jpg\",\"fileSuffix\":\"jpg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/08/6a6007c5eea44aca847344b0ea689c36.jpg\",\"size\":93672,\"filePath\":\"upload/2025/07/08/6a6007c5eea44aca847344b0ea689c36.jpg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1751961420504,\"error\":false,\"success\":true}', 0, NULL, '2025-07-08 15:57:00', 0);
INSERT INTO `sys_oper_log` VALUES (46, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":10,\"fileName\":\"2e6040c282ca4023b99154d64e256b1c.jpg\",\"originalName\":\"profile.jpg\",\"fileSuffix\":\"jpg\",\"url\":\"http://localhost:8080/file/2025/07/09/2e6040c282ca4023b99154d64e256b1c.jpg\",\"size\":93672,\"filePath\":\"2025/07/09\\\\2e6040c282ca4023b99154d64e256b1c.jpg\",\"contentType\":\"image/jpeg\",\"configKey\":\"local\",\"uploadStatus\":1},\"timestamp\":1752045805222,\"error\":false,\"success\":true}', 0, NULL, '2025-07-09 15:23:25', 5);
INSERT INTO `sys_oper_log` VALUES (47, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":11,\"fileName\":\"738b8d79e4ae4354958001222ddd4004.jpg\",\"originalName\":\"profile.jpg\",\"fileSuffix\":\"jpg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/09/738b8d79e4ae4354958001222ddd4004.jpg\",\"size\":93672,\"filePath\":\"upload/2025/07/09/738b8d79e4ae4354958001222ddd4004.jpg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1752046551316,\"error\":false,\"success\":true}', 0, NULL, '2025-07-09 15:36:10', 19562);
INSERT INTO `sys_oper_log` VALUES (48, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":12,\"fileName\":\"0a6fadf4d7804fdf86a1b371f819c0cb.jpg\",\"originalName\":\"profile.jpg\",\"fileSuffix\":\"jpg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/09/0a6fadf4d7804fdf86a1b371f819c0cb.jpg\",\"size\":93672,\"filePath\":\"upload/2025/07/09/0a6fadf4d7804fdf86a1b371f819c0cb.jpg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1752046913335,\"error\":false,\"success\":true}', 0, NULL, '2025-07-09 15:43:21', 27487);
INSERT INTO `sys_oper_log` VALUES (49, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":13,\"fileName\":\"541f2175a8d94b85bbaa2e89f3c82643.jpg\",\"originalName\":\"profile.jpg\",\"fileSuffix\":\"jpg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/09/541f2175a8d94b85bbaa2e89f3c82643.jpg\",\"size\":93672,\"filePath\":\"upload/2025/07/09/541f2175a8d94b85bbaa2e89f3c82643.jpg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1752047023383,\"error\":false,\"success\":true}', 0, NULL, '2025-07-09 15:44:19', 36373);
INSERT INTO `sys_oper_log` VALUES (50, '岗位管理', 1, 'com.mars.admin.modules.system.controller.SysPostController.save()', 'POST', 1, 'admin', '未知部门', '/system/post', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-07-09 16:10:42\",\"updateTime\":null,\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":5,\"postCode\":\"test111\",\"postName\":\"test\",\"postSort\":0,\"status\":1,\"isSystem\":null,\"remark\":\"\"}} | 描述: 新增岗位：#{#entity.postName}', '{\"code\":200,\"message\":\"新增成功\",\"data\":null,\"timestamp\":1752048642406,\"error\":false,\"success\":true}', 0, NULL, '2025-07-09 16:10:42', 7);
INSERT INTO `sys_oper_log` VALUES (51, '文件管理', 10, 'com.mars.admin.modules.base.controller.FileUploadController.upload()', 'POST', 1, NULL, NULL, '/file/upload', '127.0.0.1', NULL, '描述: 上传文件：#{#file.originalFilename}', '{\"code\":200,\"message\":\"上传成功\",\"data\":{\"id\":14,\"fileName\":\"7c035439baca475e9434b9e2daec2c00.jpg\",\"originalName\":\"profile.jpg\",\"fileSuffix\":\"jpg\",\"url\":\"http://150.158.49.140:9000/test/upload/2025/07/09/7c035439baca475e9434b9e2daec2c00.jpg\",\"size\":93672,\"filePath\":\"upload/2025/07/09/7c035439baca475e9434b9e2daec2c00.jpg\",\"contentType\":\"image/jpeg\",\"configKey\":\"minio\",\"uploadStatus\":1},\"timestamp\":1752049750887,\"error\":false,\"success\":true}', 0, NULL, '2025-07-09 16:29:10', 26);
INSERT INTO `sys_oper_log` VALUES (52, '岗位管理', 1, 'com.mars.admin.modules.system.controller.SysPostController.save()', 'POST', 1, 'admin', '未知部门', '/system/post', '127.0.0.1', NULL, '{\"entity\":{\"createTime\":\"2025-07-09 16:30:04\",\"updateTime\":null,\"createBy\":1,\"updateBy\":null,\"isDeleted\":0,\"deleteTime\":null,\"id\":6,\"postCode\":\"2323\",\"postName\":\"test1213\",\"postSort\":0,\"status\":1,\"isSystem\":null,\"remark\":\"\"}} | 描述: 新增岗位：#{#entity.postName}', '{\"code\":200,\"message\":\"新增成功\",\"data\":null,\"timestamp\":1752049804698,\"error\":false,\"success\":true}', 0, NULL, '2025-07-09 16:30:04', 23);
INSERT INTO `sys_oper_log` VALUES (53, '岗位管理', 2, 'com.mars.admin.modules.system.controller.SysPostController.changeStatus()', 'PUT', 1, 'admin', '未知部门', '/system/post/changeStatus', '127.0.0.1', NULL, '{\"post\":{\"createTime\":null,\"updateTime\":\"2025-07-09 16:31:29\",\"createBy\":null,\"updateBy\":1,\"isDeleted\":null,\"deleteTime\":null,\"id\":6,\"postCode\":null,\"postName\":null,\"postSort\":null,\"status\":0,\"isSystem\":null,\"remark\":null}} | 描述: 修改岗位状态，ID：#{#post.id}，状态：#{#post.status}', '{\"code\":200,\"message\":\"操作成功\",\"data\":null,\"timestamp\":1752049889266,\"error\":false,\"success\":true}', 0, NULL, '2025-07-09 16:31:29', 10);
INSERT INTO `sys_oper_log` VALUES (54, '岗位管理', 2, 'com.mars.admin.modules.system.controller.SysPostController.changeStatus()', 'PUT', 1, 'admin', '未知部门', '/system/post/changeStatus', '127.0.0.1', NULL, '{\"post\":{\"createTime\":null,\"updateTime\":\"2025-07-09 16:31:37\",\"createBy\":null,\"updateBy\":1,\"isDeleted\":null,\"deleteTime\":null,\"id\":6,\"postCode\":null,\"postName\":null,\"postSort\":null,\"status\":1,\"isSystem\":null,\"remark\":null}} | 描述: 修改岗位状态，ID：#{#post.id}，状态：#{#post.status}', '{\"code\":200,\"message\":\"操作成功\",\"data\":null,\"timestamp\":1752049897212,\"error\":false,\"success\":true}', 0, NULL, '2025-07-09 16:31:37', 4);
INSERT INTO `sys_oper_log` VALUES (55, '岗位管理', 3, 'com.mars.admin.modules.system.controller.SysPostController.deleteById()', 'DELETE', 1, 'admin', '未知部门', '/system/post/6', '127.0.0.1', NULL, '{\"id\":6} | 描述: 删除岗位，ID：#{#id}', '{\"code\":200,\"message\":\"删除成功\",\"data\":null,\"timestamp\":1752049900015,\"error\":false,\"success\":true}', 0, NULL, '2025-07-09 16:31:40', 5);
INSERT INTO `sys_oper_log` VALUES (56, '岗位管理', 3, 'com.mars.admin.modules.system.controller.SysPostController.deleteById()', 'DELETE', 1, 'admin', '未知部门', '/system/post/5', '127.0.0.1', NULL, '{\"id\":5} | 描述: 删除岗位，ID：#{#id}', '{\"code\":200,\"message\":\"删除成功\",\"data\":null,\"timestamp\":1752049902826,\"error\":false,\"success\":true}', 0, NULL, '2025-07-09 16:31:42', 4);
INSERT INTO `sys_oper_log` VALUES (57, '菜单管理', 3, 'com.mars.admin.modules.system.controller.SysMenuController.deleteById()', 'DELETE', 1, NULL, NULL, '/api/system/menu/30310', '127.0.0.1', NULL, '{\"id\":30310} | 描述: 删除菜单', '{\"code\":200,\"message\":\"删除成功\",\"data\":null,\"timestamp\":1781831846052,\"success\":true,\"error\":false}', 0, NULL, '2026-06-19 09:17:26', 8);
INSERT INTO `sys_oper_log` VALUES (58, '菜单管理', 3, 'com.mars.admin.modules.system.controller.SysMenuController.deleteById()', 'DELETE', 1, NULL, NULL, '/api/system/menu/30311', '127.0.0.1', NULL, '{\"id\":30311} | 描述: 删除菜单', '{\"code\":200,\"message\":\"删除成功\",\"data\":null,\"timestamp\":1781831847979,\"success\":true,\"error\":false}', 0, NULL, '2026-06-19 09:17:27', 6);

-- ----------------------------
-- Table structure for sys_oss
-- ----------------------------
DROP TABLE IF EXISTS `sys_oss`;
CREATE TABLE `sys_oss`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '对象存储主键',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件名',
  `original_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '原名',
  `file_suffix` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件后缀名',
  `url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件地址',
  `size` bigint(20) NULL DEFAULT 0 COMMENT '文件大小',
  `config_key` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '配置key',
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文件路径',
  `content_type` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文件类型',
  `upload_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '上传ID(用于分片上传)',
  `upload_status` tinyint(1) NULL DEFAULT 1 COMMENT '上传状态：0-失败，1-成功',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_config_key`(`config_key` ASC) USING BTREE,
  INDEX `idx_upload_status`(`upload_status` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '对象存储表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oss
-- ----------------------------
INSERT INTO `sys_oss` VALUES (1, '59e354e153c64b9886e4f5c7a83f214d.jpg', 'logo.jpg', 'jpg', 'http://150.158.49.140:9000/test/upload/2025/06/28/59e354e153c64b9886e4f5c7a83f214d.jpg', 60453, 'minio', 'upload/2025/06/28/59e354e153c64b9886e4f5c7a83f214d.jpg', 'image/jpeg', NULL, 1, NULL, '2025-06-28 11:55:40', '2025-06-28 11:55:40', 1, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (2, 'b5f0f4fbb41c489fa1799c50db6247de.jpg', 'img_v3_02mm_6eaf2ac0-71ba-43ed-a56f-3913e28ab79g.jpg', 'jpg', 'http://150.158.49.140:9000/test/upload/2025/07/03/b5f0f4fbb41c489fa1799c50db6247de.jpg', 100276, 'minio', 'upload/2025/07/03/b5f0f4fbb41c489fa1799c50db6247de.jpg', 'image/jpeg', NULL, 1, NULL, '2025-07-03 13:44:25', '2025-07-03 13:44:25', NULL, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (3, '55afdcc5602c458ea03a22a2bc55bf16.jpeg', '头像.jpeg', 'jpeg', 'http://150.158.49.140:9000/test/upload/2025/07/04/55afdcc5602c458ea03a22a2bc55bf16.jpeg', 8838, 'minio', 'upload/2025/07/04/55afdcc5602c458ea03a22a2bc55bf16.jpeg', 'image/jpeg', NULL, 1, NULL, '2025-07-04 11:04:33', '2025-07-04 11:04:33', NULL, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (4, 'ce27368b3efa4c1d81c0dc8c49ea8f89.jpg', 'Bears.jpg', 'jpg', 'http://150.158.49.140:9000/test/upload/2025/07/04/ce27368b3efa4c1d81c0dc8c49ea8f89.jpg', 123500, 'minio', 'upload/2025/07/04/ce27368b3efa4c1d81c0dc8c49ea8f89.jpg', 'image/jpeg', NULL, 1, NULL, '2025-07-04 11:18:33', '2025-07-04 11:18:33', NULL, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (5, '7af03b4667b14d4ba3f274a194365c19.jpeg', '头像.jpeg', 'jpeg', 'http://150.158.49.140:9000/test/upload/2025/07/04/7af03b4667b14d4ba3f274a194365c19.jpeg', 8838, 'minio', 'upload/2025/07/04/7af03b4667b14d4ba3f274a194365c19.jpeg', 'image/jpeg', NULL, 1, NULL, '2025-07-04 11:18:40', '2025-07-04 11:18:40', NULL, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (6, 'fdebb9be36184ceaa0bebf3c49f63b00.jpg', 'sex.jpg', 'jpg', 'http://150.158.49.140:9000/test/upload/2025/07/08/fdebb9be36184ceaa0bebf3c49f63b00.jpg', 39854, 'minio', 'upload/2025/07/08/fdebb9be36184ceaa0bebf3c49f63b00.jpg', 'image/jpeg', NULL, 1, NULL, '2025-07-08 13:56:10', '2025-07-08 13:58:54', NULL, NULL, 1, '2025-07-08 13:58:54');
INSERT INTO `sys_oss` VALUES (7, '3098111a10b340d79926b877bedbb8ea.jpg', 'img_v3_02mm_6eaf2ac0-71ba-43ed-a56f-3913e28ab79g.jpg', 'jpg', 'http://150.158.49.140:9000/test/upload/2025/07/08/3098111a10b340d79926b877bedbb8ea.jpg', 100276, 'minio', 'upload/2025/07/08/3098111a10b340d79926b877bedbb8ea.jpg', 'image/jpeg', NULL, 1, NULL, '2025-07-08 15:55:44', '2025-07-08 15:55:44', NULL, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (8, '05d75ad7b8aa400183ea2712293ca9c4.jpg', 'profile.jpg', 'jpg', 'http://150.158.49.140:9000/test/upload/2025/07/08/05d75ad7b8aa400183ea2712293ca9c4.jpg', 93672, 'minio', 'upload/2025/07/08/05d75ad7b8aa400183ea2712293ca9c4.jpg', 'image/jpeg', NULL, 1, NULL, '2025-07-08 15:56:26', '2025-07-08 15:56:26', NULL, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (9, '6a6007c5eea44aca847344b0ea689c36.jpg', 'profile.jpg', 'jpg', 'http://150.158.49.140:9000/test/upload/2025/07/08/6a6007c5eea44aca847344b0ea689c36.jpg', 93672, 'minio', 'upload/2025/07/08/6a6007c5eea44aca847344b0ea689c36.jpg', 'image/jpeg', NULL, 1, NULL, '2025-07-08 15:57:00', '2025-07-08 15:57:00', NULL, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (10, '2e6040c282ca4023b99154d64e256b1c.jpg', 'profile.jpg', 'jpg', 'http://localhost:8080/file/2025/07/09/2e6040c282ca4023b99154d64e256b1c.jpg', 93672, 'local', '2025/07/09\\2e6040c282ca4023b99154d64e256b1c.jpg', 'image/jpeg', NULL, 1, NULL, '2025-07-09 15:23:25', '2025-07-09 15:23:25', NULL, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (11, '738b8d79e4ae4354958001222ddd4004.jpg', 'profile.jpg', 'jpg', 'http://150.158.49.140:9000/test/upload/2025/07/09/738b8d79e4ae4354958001222ddd4004.jpg', 93672, 'minio', 'upload/2025/07/09/738b8d79e4ae4354958001222ddd4004.jpg', 'image/jpeg', NULL, 1, NULL, '2025-07-09 15:35:51', '2025-07-09 15:35:51', NULL, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (12, '0a6fadf4d7804fdf86a1b371f819c0cb.jpg', 'profile.jpg', 'jpg', 'http://150.158.49.140:9000/test/upload/2025/07/09/0a6fadf4d7804fdf86a1b371f819c0cb.jpg', 93672, 'minio', 'upload/2025/07/09/0a6fadf4d7804fdf86a1b371f819c0cb.jpg', 'image/jpeg', NULL, 1, NULL, '2025-07-09 15:41:53', '2025-07-09 15:41:53', NULL, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (13, '541f2175a8d94b85bbaa2e89f3c82643.jpg', 'profile.jpg', 'jpg', 'http://150.158.49.140:9000/test/upload/2025/07/09/541f2175a8d94b85bbaa2e89f3c82643.jpg', 93672, 'minio', 'upload/2025/07/09/541f2175a8d94b85bbaa2e89f3c82643.jpg', 'image/jpeg', NULL, 1, NULL, '2025-07-09 15:43:43', '2025-07-09 15:43:43', NULL, NULL, 0, NULL);
INSERT INTO `sys_oss` VALUES (14, '7c035439baca475e9434b9e2daec2c00.jpg', 'profile.jpg', 'jpg', 'http://150.158.49.140:9000/test/upload/2025/07/09/7c035439baca475e9434b9e2daec2c00.jpg', 93672, 'minio', 'upload/2025/07/09/7c035439baca475e9434b9e2daec2c00.jpg', 'image/jpeg', NULL, 1, NULL, '2025-07-09 16:29:10', '2025-07-09 16:29:10', NULL, NULL, 0, NULL);

-- ----------------------------
-- Table structure for sys_oss_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_oss_config`;
CREATE TABLE `sys_oss_config`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '配置ID',
  `config_key` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '配置key',
  `access_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'accessKey',
  `secret_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'secretKey',
  `bucket_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '桶名称',
  `prefix` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '前缀',
  `endpoint` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '访问站点',
  `domain` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '自定义域名',
  `is_https` tinyint(1) NULL DEFAULT 0 COMMENT '是否https：0-否，1-是',
  `region` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '区域',
  `access_policy` tinyint(1) NULL DEFAULT 1 COMMENT '桶权限类型：0-private，1-public，2-custom',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态：0-停用，1-启用',
  `ext1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '扩展字段1',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_config_key`(`config_key` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'OSS配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oss_config
-- ----------------------------
INSERT INTO `sys_oss_config` VALUES (1, 'minio', 'admin', 'admin123mars', 'test', '', 'http://150.158.49.140:9000', 'http://150.158.49.140:9000', 0, 'us-east-1', 1, 1, NULL, 'MinIO本地存储配置', '2025-06-27 16:00:00', '2025-06-28 11:43:15', 1, NULL, 0, NULL);
INSERT INTO `sys_oss_config` VALUES (2, 'aliyun', '', '', '', '', '', '', 1, 'oss-cn-beijing', 0, 0, NULL, '阿里云OSS配置', '2025-06-27 16:00:00', '2025-06-27 16:00:00', 1, NULL, 0, NULL);
INSERT INTO `sys_oss_config` VALUES (3, 'local', '', '', '', 'upload', '', '', 0, '', 1, 1, NULL, '本地存储配置', '2025-06-27 16:00:00', '2025-06-27 16:00:00', 1, NULL, 0, NULL);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int(11) NULL DEFAULT 0 COMMENT '显示顺序',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态：0-停用，1-正常',
  `is_system` tinyint(1) NULL DEFAULT 0 COMMENT '是否系统岗位：0-否，1-是(不可删除)',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_post_code`(`post_code` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_post_sort`(`post_sort` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统岗位表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'CEO', '董事长', 1, 1, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_post` VALUES (2, 'CTO', '技术总监', 2, 1, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_post` VALUES (3, 'DEV', '开发工程师', 3, 1, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_post` VALUES (4, 'TEST', '测试工程师', 4, 1, 1, NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_post` VALUES (5, 'test111', 'test', 0, 1, 0, '', '2025-07-09 16:10:42', '2025-07-09 16:31:42', 1, NULL, 1, '2025-07-09 16:31:42');
INSERT INTO `sys_post` VALUES (6, '2323', 'test1213', 0, 1, 0, '', '2025-07-09 16:30:04', '2025-07-09 16:31:40', 1, 1, 1, '2025-07-09 16:31:40');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色名称',
  `role_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色编码',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int(11) NULL DEFAULT 0 COMMENT '显示顺序',
  `data_scope` tinyint(1) NULL DEFAULT 1 COMMENT '数据范围：1-全部，2-自定义，3-本部门，4-本部门及以下，5-仅本人',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `is_system` tinyint(1) NULL DEFAULT 0 COMMENT '是否系统角色：0-否，1-是(不可删除)',
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色描述',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_role_code`(`role_code` ASC) USING BTREE,
  UNIQUE INDEX `uk_role_key`(`role_key` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_role_sort`(`role_sort` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统角色表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'SUPER_ADMIN', 'admin', 1, 1, 1, 1, 1, 1, '超级管理员', '', '2025-06-25 16:34:16', '2025-07-08 11:33:30', 1, 1, 0, NULL);
INSERT INTO `sys_role` VALUES (2, '系统管理员', 'SYSTEM_ADMIN', 'system', 2, 2, 1, 1, 1, 1, '系统管理员', NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);
INSERT INTO `sys_role` VALUES (3, '普通用户', 'COMMON_USER', 'common', 3, 5, 1, 1, 1, 0, '普通用户', NULL, '2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `dept_id` bigint(20) NOT NULL COMMENT '部门ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE,
  INDEX `idx_role_id`(`role_id` ASC) USING BTREE,
  INDEX `idx_dept_id`(`dept_id` ASC) USING BTREE,
  CONSTRAINT `fk_sys_role_dept_dept` FOREIGN KEY (`dept_id`) REFERENCES `sys_dept` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_sys_role_dept_role` FOREIGN KEY (`role_id`) REFERENCES `sys_role` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '角色和部门关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `menu_id` bigint(20) NOT NULL COMMENT '菜单ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE,
  INDEX `idx_role_id`(`role_id` ASC) USING BTREE,
  INDEX `idx_menu_id`(`menu_id` ASC) USING BTREE,
  CONSTRAINT `fk_sys_role_menu_menu` FOREIGN KEY (`menu_id`) REFERENCES `sys_menu` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_sys_role_menu_role` FOREIGN KEY (`role_id`) REFERENCES `sys_role` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '角色菜单关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (1, 1, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 100, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 101, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 102, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 103, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 104, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 105, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 106, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 110, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 111, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 107, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 108, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 109, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1100, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1101, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1102, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1103, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 301, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 302, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 303, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1000, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1001, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1002, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1003, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1004, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1005, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1006, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1007, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1008, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1009, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1010, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1011, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1012, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1013, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1014, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1015, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1016, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1017, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1018, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1070, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1071, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1072, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1080, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1081, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1082, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1083, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 1084, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2100, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2101, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2102, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2103, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2104, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2105, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2106, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2107, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2108, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2109, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2110, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2111, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2112, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2113, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2114, '2026-06-19 09:49:45', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2115, '2026-06-19 09:49:45', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2116, '2026-06-19 09:49:45', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2117, '2026-06-19 09:49:45', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2118, '2026-06-19 09:49:45', 1);
INSERT INTO `sys_role_menu` VALUES (1, 2119, '2026-06-19 09:49:45', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30201, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30202, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30203, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30204, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30301, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30302, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30303, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30304, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30305, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30306, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30308, '2025-07-08 11:33:28', 1);
INSERT INTO `sys_role_menu` VALUES (1, 30309, '2025-07-08 11:57:25', NULL);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码(MD5加密)',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '昵称',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '手机号',
  `open_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '微信OpenId，用于小程序登录',
  `avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像URL',
  `gender` tinyint(1) NULL DEFAULT 0 COMMENT '性别：0-未知，1-男，2-女',
  `birthday` date NULL DEFAULT NULL COMMENT '生日',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `user_type` tinyint(1) NULL DEFAULT 1 COMMENT '用户类型：1-系统用户，2-普通用户',
  `login_count` int(11) NULL DEFAULT 0 COMMENT '登录次数',
  `last_login_time` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `last_login_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '最后登录IP',
  `password_update_time` datetime NULL DEFAULT NULL COMMENT '密码修改时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE,
  UNIQUE INDEX `uk_email`(`email` ASC) USING BTREE,
  UNIQUE INDEX `uk_phone`(`phone` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_user_type`(`user_type` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE,
  INDEX `idx_open_id`(`open_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '超级管理员', '系统管理员', 'admin@mars.com', '184****8369', NULL, 'http://150.158.49.140:9000/test/upload/2025/07/08/6a6007c5eea44aca847344b0ea689c36.jpg', 0, '2025-07-03', 1, 1, 127, '2026-07-12 20:36:25', '0:0:0:0:0:0:0:1', '2025-07-04 11:19:05', '系统默认超级管理员', '2025-06-25 16:34:16', '2026-07-12 20:36:25', 1, 1, 0, NULL);

-- ----------------------------
-- Table structure for sys_user_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_dept`;
CREATE TABLE `sys_user_dept`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `dept_id` bigint(20) NOT NULL COMMENT '部门ID',
  `is_main` tinyint(1) NULL DEFAULT 0 COMMENT '是否主部门：0-否，1-是',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`user_id`, `dept_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_dept_id`(`dept_id` ASC) USING BTREE,
  INDEX `idx_is_main`(`is_main` ASC) USING BTREE,
  CONSTRAINT `fk_sys_user_dept_dept` FOREIGN KEY (`dept_id`) REFERENCES `sys_dept` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_sys_user_dept_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户部门关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_dept
-- ----------------------------
INSERT INTO `sys_user_dept` VALUES (1, 100, 1, '2025-06-25 16:34:16', 1);

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `post_id` bigint(20) NOT NULL COMMENT '岗位ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_post_id`(`post_id` ASC) USING BTREE,
  CONSTRAINT `fk_sys_user_post_post` FOREIGN KEY (`post_id`) REFERENCES `sys_post` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_sys_user_post_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户岗位关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1, '2025-06-25 16:34:16', 1);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_role_id`(`role_id` ASC) USING BTREE,
  CONSTRAINT `fk_sys_user_role_role` FOREIGN KEY (`role_id`) REFERENCES `sys_role` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_sys_user_role_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1, '2025-06-25 16:34:16', 1);

-- ----------------------------
-- Table structure for tb_chat_message
-- ----------------------------
DROP TABLE IF EXISTS `tb_chat_message`;
CREATE TABLE `tb_chat_message`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '消息ID',
  `session_id` bigint(20) NOT NULL COMMENT '会话ID',
  `sender_id` bigint(20) NOT NULL COMMENT '发送者ID',
  `receiver_id` bigint(20) NOT NULL COMMENT '接收者ID',
  `message_type` tinyint(4) NULL DEFAULT 1 COMMENT '消息类型：1-文本，2-图片，3-语音，4-视频，5-位置，6-文件',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '消息内容',
  `media_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '媒体文件URL',
  `media_size` bigint(20) NULL DEFAULT NULL COMMENT '媒体文件大小',
  `media_duration` int(11) NULL DEFAULT NULL COMMENT '媒体时长（秒）',
  `thumbnail_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '缩略图URL',
  `location_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '位置名称',
  `latitude` decimal(10, 7) NULL DEFAULT NULL COMMENT '纬度',
  `longitude` decimal(10, 7) NULL DEFAULT NULL COMMENT '经度',
  `extra_data` json NULL COMMENT '扩展数据',
  `is_read` tinyint(4) NULL DEFAULT 0 COMMENT '是否已读：0-未读，1-已读',
  `read_time` datetime NULL DEFAULT NULL COMMENT '读取时间',
  `is_recalled` tinyint(4) NULL DEFAULT 0 COMMENT '是否撤回：0-否，1-是',
  `recall_time` datetime NULL DEFAULT NULL COMMENT '撤回时间',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '消息状态：0-删除，1-正常，2-发送失败',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发送时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_session_id`(`session_id` ASC) USING BTREE,
  INDEX `idx_sender_id`(`sender_id` ASC) USING BTREE,
  INDEX `idx_receiver_id`(`receiver_id` ASC) USING BTREE,
  INDEX `idx_is_read`(`is_read` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '私信消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of tb_chat_message
-- ----------------------------

-- ----------------------------
-- Table structure for tb_chat_session
-- ----------------------------
DROP TABLE IF EXISTS `tb_chat_session`;
CREATE TABLE `tb_chat_session`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '会话ID',
  `session_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '会话唯一标识',
  `user1_id` bigint(20) NOT NULL COMMENT '用户1 ID',
  `user2_id` bigint(20) NOT NULL COMMENT '用户2 ID',
  `last_message_id` bigint(20) NULL DEFAULT NULL COMMENT '最后一条消息ID',
  `last_message_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '最后一条消息内容',
  `last_message_time` datetime NULL DEFAULT NULL COMMENT '最后消息时间',
  `last_message_type` tinyint(4) NULL DEFAULT 1 COMMENT '最后消息类型：1-文本，2-图片，3-语音，4-视频，5-位置',
  `user1_unread_count` int(11) NULL DEFAULT 0 COMMENT '用户1未读消息数',
  `user2_unread_count` int(11) NULL DEFAULT 0 COMMENT '用户2未读消息数',
  `user1_delete_time` datetime NULL DEFAULT NULL COMMENT '用户1删除时间',
  `user2_delete_time` datetime NULL DEFAULT NULL COMMENT '用户2删除时间',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '会话状态：0-已删除，1-正常',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_session_key`(`session_key` ASC) USING BTREE,
  INDEX `idx_user1_id`(`user1_id` ASC) USING BTREE,
  INDEX `idx_user2_id`(`user2_id` ASC) USING BTREE,
  INDEX `idx_last_message_time`(`last_message_time` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '私信会话表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of tb_chat_session
-- ----------------------------

-- ----------------------------
-- Table structure for tb_user
-- ----------------------------
DROP TABLE IF EXISTS `tb_user`;
CREATE TABLE `tb_user`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '昵称',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像URL',
  `gender` tinyint(4) NULL DEFAULT 0 COMMENT '性别：0-未知，1-男，2-女',
  `birthday` date NULL DEFAULT NULL COMMENT '生日',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码（加密）',
  `salt` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码盐值',
  `wechat_openid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '微信OpenID',
  `wechat_unionid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '微信UnionID',
  `qq_openid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'QQ OpenID',
  `level` int(11) NULL DEFAULT 1 COMMENT '用户等级',
  `experience` int(11) NULL DEFAULT 0 COMMENT '经验值',
  `points` int(11) NULL DEFAULT 0 COMMENT '积分',
  `travel_days` int(11) NULL DEFAULT 0 COMMENT '旅行天数',
  `travel_cities` int(11) NULL DEFAULT 0 COMMENT '到过城市数',
  `travel_countries` int(11) NULL DEFAULT 0 COMMENT '到过国家数',
  `followers_count` int(11) NULL DEFAULT 0 COMMENT '粉丝数',
  `following_count` int(11) NULL DEFAULT 0 COMMENT '关注数',
  `posts_count` int(11) NULL DEFAULT 0 COMMENT '发帖数',
  `likes_count` int(11) NULL DEFAULT 0 COMMENT '获赞数',
  `signature` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '个性签名',
  `location` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '所在地',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '状态：0-禁用，1-正常，2-审核中',
  `is_verified` tinyint(4) NULL DEFAULT 0 COMMENT '是否认证：0-否，1-是',
  `verified_type` tinyint(4) NULL DEFAULT 0 COMMENT '认证类型：0-无，1-个人，2-企业，3-官方',
  `last_login_time` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `last_login_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '最后登录IP',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_deleted` tinyint(4) NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `delete_time` datetime NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE,
  UNIQUE INDEX `uk_phone`(`phone` ASC) USING BTREE,
  UNIQUE INDEX `uk_email`(`email` ASC) USING BTREE,
  UNIQUE INDEX `uk_wechat_openid`(`wechat_openid` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_level`(`level` ASC) USING BTREE,
  INDEX `idx_is_deleted`(`is_deleted` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户基础表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of tb_user
-- ----------------------------
INSERT INTO `tb_user` VALUES (1, 'testuser1', '旅行达人小王', NULL, '13800138001', 'user1@test.com', 'https://example.com/avatar1.jpg', 1, NULL, 'e10adc3949ba59abbe56e057f20f883e', 'salt123', NULL, NULL, NULL, 3, 450, 1200, 0, 0, 0, 4, 3, 1, 4, '走遍天下，记录美好', '北京市', 1, 0, 0, NULL, NULL, '2025-07-26 17:01:56', '2025-07-26 17:03:42', 0, NULL);
INSERT INTO `tb_user` VALUES (2, 'testuser2', '摄影师小李', NULL, '13800138002', 'user2@test.com', 'https://example.com/avatar2.jpg', 2, NULL, 'e10adc3949ba59abbe56e057f20f883e', 'salt123', NULL, NULL, NULL, 2, 280, 800, 0, 0, 0, 4, 3, 1, 4, '用镜头捕捉世界的美', '上海市', 1, 0, 0, NULL, NULL, '2025-07-26 17:01:56', '2025-07-26 17:03:42', 0, NULL);
INSERT INTO `tb_user` VALUES (3, 'testuser3', '美食探索者', NULL, '13800138003', 'user3@test.com', 'https://example.com/avatar3.jpg', 1, NULL, 'e10adc3949ba59abbe56e057f20f883e', 'salt123', NULL, NULL, NULL, 4, 750, 2000, 0, 0, 0, 4, 4, 1, 4, '品味世界各地美食', '广州市', 1, 0, 0, NULL, NULL, '2025-07-26 17:01:56', '2025-07-26 17:03:42', 0, NULL);
INSERT INTO `tb_user` VALUES (4, 'testuser4', '户外运动爱好者', NULL, '13800138004', 'user4@test.com', 'https://example.com/avatar4.jpg', 1, NULL, 'e10adc3949ba59abbe56e057f20f883e', 'salt123', NULL, NULL, NULL, 2, 320, 900, 0, 0, 0, 3, 3, 1, 4, '热爱户外，挑战极限', '深圳市', 1, 0, 0, NULL, NULL, '2025-07-26 17:01:56', '2025-07-26 17:03:42', 0, NULL);
INSERT INTO `tb_user` VALUES (5, 'testuser5', '文艺青年小张', NULL, '13800138005', 'user5@test.com', 'https://example.com/avatar5.jpg', 2, NULL, 'e10adc3949ba59abbe56e057f20f883e', 'salt123', NULL, NULL, NULL, 1, 80, 300, 0, 0, 0, 2, 4, 1, 3, '寻找诗和远方', '杭州市', 1, 0, 0, NULL, NULL, '2025-07-26 17:01:56', '2025-07-26 17:03:42', 0, NULL);

-- ----------------------------
-- Table structure for tb_user_collection
-- ----------------------------
DROP TABLE IF EXISTS `tb_user_collection`;
CREATE TABLE `tb_user_collection`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '收藏ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `folder_id` bigint(20) NULL DEFAULT 0 COMMENT '收藏夹ID，0为默认收藏夹',
  `object_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '收藏类型：post,activity,user',
  `object_id` bigint(20) NOT NULL COMMENT '收藏对象ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '收藏时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_object`(`user_id` ASC, `object_type` ASC, `object_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_folder_id`(`folder_id` ASC) USING BTREE,
  INDEX `idx_object_type`(`object_type` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户收藏表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of tb_user_collection
-- ----------------------------

-- ----------------------------
-- Table structure for tb_user_device
-- ----------------------------
DROP TABLE IF EXISTS `tb_user_device`;
CREATE TABLE `tb_user_device`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '设备ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `device_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备唯一标识',
  `device_token` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '推送令牌',
  `platform` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '平台：ios,android,wechat,web',
  `device_model` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '设备型号',
  `system_version` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '系统版本',
  `app_version` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'APP版本',
  `is_active` tinyint(4) NULL DEFAULT 1 COMMENT '是否活跃：0-否，1-是',
  `last_active_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后活跃时间',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_device`(`user_id` ASC, `device_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_platform`(`platform` ASC) USING BTREE,
  INDEX `idx_is_active`(`is_active` ASC) USING BTREE,
  INDEX `idx_last_active_time`(`last_active_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户设备表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of tb_user_device
-- ----------------------------

-- ----------------------------
-- Table structure for tb_user_follow
-- ----------------------------
DROP TABLE IF EXISTS `tb_user_follow`;
CREATE TABLE `tb_user_follow`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) NOT NULL COMMENT '关注者用户ID',
  `follow_user_id` bigint(20) NOT NULL COMMENT '被关注者用户ID',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '状态：0-取消关注，1-关注中',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '关注时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_follow`(`user_id` ASC, `follow_user_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_follow_user_id`(`follow_user_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户关注关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of tb_user_follow
-- ----------------------------
INSERT INTO `tb_user_follow` VALUES (1, 1, 2, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (2, 1, 3, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (3, 1, 4, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (4, 2, 1, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (5, 2, 3, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (6, 2, 5, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (7, 3, 1, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (8, 3, 2, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (9, 3, 4, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (10, 3, 5, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (11, 4, 1, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (12, 4, 2, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (13, 4, 3, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (14, 5, 1, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (15, 5, 2, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (16, 5, 3, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');
INSERT INTO `tb_user_follow` VALUES (17, 5, 4, 1, '2025-07-26 17:01:56', '2025-07-26 17:01:56');

SET FOREIGN_KEY_CHECKS = 1;
