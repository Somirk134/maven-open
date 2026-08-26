package com.mavenopen.admin.modules.system.mapper;

import com.mavenopen.admin.modules.base.mapper.BasePlusMapper;
import com.mavenopen.admin.modules.system.entity.SysJobLog;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface SysJobLogMapper extends BasePlusMapper<SysJobLog> {

    int cleanJobLog();
}
