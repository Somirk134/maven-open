package com.mavenopen.admin.modules.system.service.impl;

import com.mavenopen.admin.modules.base.service.impl.BaseServiceImpl;
import com.mavenopen.admin.modules.system.dto.ApiLogStatsVO;
import com.mavenopen.admin.modules.system.entity.SysApiLog;
import com.mavenopen.admin.modules.system.mapper.SysApiLogMapper;
import com.mavenopen.admin.modules.system.service.ISysApiLogService;
import com.mybatisflex.core.paginate.Page;
import com.mybatisflex.core.query.QueryWrapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import static com.mavenopen.admin.modules.system.entity.table.SysApiLogTableDef.SYS_API_LOG;

/**
 * 接口日志 Service 实现
 */
@Service
public class SysApiLogServiceImpl extends BaseServiceImpl<SysApiLog> implements ISysApiLogService {

    @Autowired
    private SysApiLogMapper sysApiLogMapper;

    @Override
    public Page<SysApiLog> selectApiLogPage(Page<SysApiLog> page, SysApiLog apiLog) {
        QueryWrapper query = QueryWrapper.create().from(SYS_API_LOG);

        if (StringUtils.hasText(apiLog.getOperName())) {
            query.and(SYS_API_LOG.OPER_NAME.like(apiLog.getOperName()));
        }
        if (StringUtils.hasText(apiLog.getRequestUrl())) {
            query.and(SYS_API_LOG.REQUEST_URL.like(apiLog.getRequestUrl()));
        }
        if (StringUtils.hasText(apiLog.getRequestMethod())) {
            query.and(SYS_API_LOG.REQUEST_METHOD.eq(apiLog.getRequestMethod()));
        }
        if (apiLog.getStatus() != null) {
            query.and(SYS_API_LOG.STATUS.eq(apiLog.getStatus()));
        }
        if (StringUtils.hasText(apiLog.getOperIp())) {
            query.and(SYS_API_LOG.OPER_IP.like(apiLog.getOperIp()));
        }

        query.orderBy(SYS_API_LOG.CREATE_TIME.desc());
        return this.page(page, query);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean insertApiLog(SysApiLog apiLog) {
        return this.save(apiLog);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean cleanApiLog() {
        return sysApiLogMapper.cleanApiLog() >= 0;
    }

    @Override
    public List<SysApiLog> exportApiLog(SysApiLog apiLog) {
        QueryWrapper query = QueryWrapper.create().from(SYS_API_LOG);

        if (StringUtils.hasText(apiLog.getOperName())) {
            query.and(SYS_API_LOG.OPER_NAME.like(apiLog.getOperName()));
        }
        if (StringUtils.hasText(apiLog.getRequestUrl())) {
            query.and(SYS_API_LOG.REQUEST_URL.like(apiLog.getRequestUrl()));
        }
        if (apiLog.getStatus() != null) {
            query.and(SYS_API_LOG.STATUS.eq(apiLog.getStatus()));
        }

        query.orderBy(SYS_API_LOG.CREATE_TIME.desc());
        return this.list(query);
    }

    @Override
    public ApiLogStatsVO getStats(int hours) {
        int safeHours = hours <= 0 ? 24 : Math.min(hours, 168);
        ApiLogStatsVO vo = new ApiLogStatsVO();

        Map<String, Object> overview = sysApiLogMapper.selectOverview(safeHours);
        if (overview != null) {
            vo.setTotal(toLong(overview.get("total")));
            vo.setSuccessCount(toLong(overview.get("successCount")));
            vo.setErrorCount(toLong(overview.get("errorCount")));
            vo.setAvgCostTime(toDouble(overview.get("avgCostTime")));
        }

        vo.setMethodStats(toNameValues(sysApiLogMapper.selectMethodStats(safeHours)));
        vo.setStatusStats(toNameValues(sysApiLogMapper.selectStatusStats(safeHours)));
        vo.setTopUrls(toNameValues(sysApiLogMapper.selectTopUrls(safeHours, 8)));

        List<ApiLogStatsVO.TrendPoint> trend = new ArrayList<>();
        List<Map<String, Object>> trendRows = sysApiLogMapper.selectHourlyTrend(safeHours);
        if (trendRows != null) {
            for (Map<String, Object> row : trendRows) {
                trend.add(new ApiLogStatsVO.TrendPoint(
                        String.valueOf(row.get("timeLabel")),
                        toLong(row.get("total")),
                        toLong(row.get("errorCount")),
                        toDouble(row.get("avgCost"))
                ));
            }
        }
        vo.setTrend(trend);
        return vo;
    }

    private List<ApiLogStatsVO.NameValue> toNameValues(List<Map<String, Object>> rows) {
        List<ApiLogStatsVO.NameValue> list = new ArrayList<>();
        if (rows == null) {
            return list;
        }
        for (Map<String, Object> row : rows) {
            Object name = row.get("name");
            list.add(new ApiLogStatsVO.NameValue(
                    name == null ? "未知" : String.valueOf(name),
                    toLong(row.get("value"))
            ));
        }
        return list;
    }

    private long toLong(Object value) {
        if (value == null) {
            return 0L;
        }
        if (value instanceof Number number) {
            return number.longValue();
        }
        try {
            return Long.parseLong(String.valueOf(value));
        } catch (Exception e) {
            return 0L;
        }
    }

    private double toDouble(Object value) {
        if (value == null) {
            return 0D;
        }
        if (value instanceof Number number) {
            return number.doubleValue();
        }
        try {
            return Double.parseDouble(String.valueOf(value));
        } catch (Exception e) {
            return 0D;
        }
    }
}
