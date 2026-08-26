package com.mavenopen.admin.modules.user.mapper;

import com.mavenopen.admin.modules.user.entity.UserFollow;
import com.mybatisflex.core.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户关注关系Mapper
 *
 * @author Maven Open
 */
@Mapper
public interface UserFollowMapper extends BaseMapper<UserFollow> {
}