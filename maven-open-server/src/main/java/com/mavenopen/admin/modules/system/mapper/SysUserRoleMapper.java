package com.mavenopen.admin.modules.system.mapper;

import com.mavenopen.admin.modules.base.mapper.BasePlusMapper;
import com.mavenopen.admin.modules.system.entity.SysUserRole;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户角色关联Mapper接口
 *
 * @author Maven Open
 */
@Mapper
public interface SysUserRoleMapper extends BasePlusMapper<SysUserRole> {
}
