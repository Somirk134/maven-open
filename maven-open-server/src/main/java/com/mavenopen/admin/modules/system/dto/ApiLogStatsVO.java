package com.mavenopen.admin.modules.system.dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.util.ArrayList;
import java.util.List;

/**
 * 接口日志统计
 */
@Data
@Schema(description = "接口日志统计")
public class ApiLogStatsVO {

    @Schema(description = "总请求数")
    private Long total = 0L;

    @Schema(description = "成功数")
    private Long successCount = 0L;

    @Schema(description = "异常数")
    private Long errorCount = 0L;

    @Schema(description = "平均耗时(ms)")
    private Double avgCostTime = 0D;

    @Schema(description = "请求方式分布")
    private List<NameValue> methodStats = new ArrayList<>();

    @Schema(description = "状态分布")
    private List<NameValue> statusStats = new ArrayList<>();

    @Schema(description = "近24小时趋势")
    private List<TrendPoint> trend = new ArrayList<>();

    @Schema(description = "Top 请求地址")
    private List<NameValue> topUrls = new ArrayList<>();

    @Data
    public static class NameValue {
        private String name;
        private Long value;

        public NameValue() {
        }

        public NameValue(String name, Long value) {
            this.name = name;
            this.value = value;
        }
    }

    @Data
    public static class TrendPoint {
        private String time;
        private Long total;
        private Long error;
        private Double avgCost;

        public TrendPoint() {
        }

        public TrendPoint(String time, Long total, Long error, Double avgCost) {
            this.time = time;
            this.total = total;
            this.error = error;
            this.avgCost = avgCost;
        }
    }
}
