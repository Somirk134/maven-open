package com.mars.admin.modules.system.mapper;

import com.mars.admin.modules.base.mapper.BasePlusMapper;
import com.mars.admin.modules.system.entity.SysJobLog;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface SysJobLogMapper extends BasePlusMapper<SysJobLog> {

    int cleanJobLog();
}
