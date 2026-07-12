package com.mars.admin.framework.quartz.task;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

/**
 * 定时任务调度测试
 * 调用目标示例：
 * marsTask.ryNoParams
 * marsTask.ryParams('hello')
 * marsTask.ryMultipleParams('hello', true, 1L, 2.5D, 3)
 */
@Slf4j
@Component("marsTask")
public class MarsTask {

    public void ryMultipleParams(String s, Boolean b, Long l, Double d, Integer i) {
        log.info("执行多参方法：字符串={}, 布尔={}, 长整型={}, 浮点={}, 整形={}", s, b, l, d, i);
    }

    public void ryParams(String params) {
        log.info("执行有参方法：{}", params);
    }

    public void ryNoParams() {
        log.info("执行无参方法");
    }
}
