-- 修复：文件配置并入系统配置后，OSS 菜单 status=0 导致 system:ossConfig:* 权限丢失
-- 菜单仍隐藏（visible=0），但 status=1 以便权限查询生效；按钮挂到「系统配置」下便于角色授权

-- 1) 父菜单：继续隐藏，恢复启用状态（保留 system:ossConfig:list）
UPDATE `sys_menu`
SET `status` = 1,
    `visible` = 0,
    `remark` = 'OSS配置（已迁移至系统配置-文件配置，仅保留权限）',
    `update_time` = NOW()
WHERE `id` = 303;

-- 2) 按钮权限：启用 + 隐藏，挂到系统配置(111) 下
UPDATE `sys_menu`
SET `parent_id` = 111,
    `status` = 1,
    `visible` = 0,
    `update_time` = NOW()
WHERE `id` IN (30301, 30302, 30303, 30304, 30305);

-- 3) 确保超管角色拥有这些权限菜单
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `create_time`, `create_by`)
SELECT 1, m.id, NOW(), 1 FROM (
    SELECT 303 AS id UNION ALL SELECT 30301 UNION ALL SELECT 30302 UNION ALL SELECT 30303 UNION ALL SELECT 30304 UNION ALL SELECT 30305 UNION ALL SELECT 111
) m
WHERE NOT EXISTS (
    SELECT 1 FROM `sys_role_menu` rm WHERE rm.role_id = 1 AND rm.menu_id = m.id
);
