package com.mars.admin.framework.config;

import com.mars.admin.framework.interceptor.ApiSignInterceptor;
import com.mars.admin.framework.interceptor.ProductionReadOnlyInterceptor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * Spring MVC 配置类
 *
 * @author Mars.wq
 */
@Slf4j
@Configuration
public class WebMvcConfig implements WebMvcConfigurer {

    @Value("${file.upload.path:./upload}")
    private String uploadPath;

    @Autowired
    private ProductionReadOnlyInterceptor productionReadOnlyInterceptor;

    @Autowired
    private ApiSignInterceptor apiSignInterceptor;

    /**
     * 配置拦截器
     */
    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        // 添加生产环境只读拦截器
        registry.addInterceptor(productionReadOnlyInterceptor)
                .addPathPatterns("/**")
                .excludePathPatterns(
                        "/static/**",
                        "/public/**",
                        "/webjars/**",
                        "/favicon.ico",
                        "/error",
                        "/doc.html",
                        "/swagger-ui.html",
                        "/swagger-ui/**",
                        "/v3/api-docs/**",
                        "/knife4j/**",
                        "/druid/**",
                        "/actuator/**",
                        "/sqlLog.html",
                        "/sqlLog/**"
                );

        // 接口签名校验
        registry.addInterceptor(apiSignInterceptor)
                .addPathPatterns("/**")
                .excludePathPatterns(
                        "/auth/**",
                        "/system/setting/**",
                        "/static/**",
                        "/public/**",
                        "/webjars/**",
                        "/favicon.ico",
                        "/error",
                        "/doc.html",
                        "/swagger-ui.html",
                        "/swagger-ui/**",
                        "/v3/api-docs/**",
                        "/knife4j/**",
                        "/druid/**",
                        "/actuator/**"
                )
                .order(10);

        log.info("拦截器已配置：只读拦截 + 签名校验");
    }

    /**
     * 配置静态资源访问
     * 将上传文件目录映射为静态资源路径，以便直接访问
     */
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // 配置本地文件上传目录映射，直接映射到upload目录
        String filePath = "file:" + uploadPath + "/";
        log.info("配置本地上传文件目录映射: {} -> /file/**", filePath);
        registry.addResourceHandler("/file/**")
                .addResourceLocations(filePath)
                .setCachePeriod(3600) // 缓存一小时
                .resourceChain(true);
                
        // 增加一个日志输出便于调试
        log.info("上传目录物理路径: {}", uploadPath);
    }
} 