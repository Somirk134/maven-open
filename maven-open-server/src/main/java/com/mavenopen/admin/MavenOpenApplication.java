package com.mavenopen.admin;

import com.mavenopen.admin.framework.anno.MavenOpenAdminStarter;
import org.springframework.boot.SpringApplication;

/**
 * 启动类
 *
 * @author Maven Open
 * @version 1.0
 * @date 2026-06-05
 */
@MavenOpenAdminStarter
public class MavenOpenApplication {


    public static void main(String[] args) {
        SpringApplication.run(MavenOpenApplication.class, args);
    }
}
