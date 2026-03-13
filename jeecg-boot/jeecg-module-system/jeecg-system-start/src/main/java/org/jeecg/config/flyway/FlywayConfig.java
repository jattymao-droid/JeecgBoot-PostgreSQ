package org.jeecg.config.flyway;

import com.baomidou.dynamic.datasource.DynamicRoutingDataSource;
import jakarta.annotation.PostConstruct;
import lombok.extern.slf4j.Slf4j;
import org.flywaydb.core.Flyway;
import org.flywaydb.core.api.FlywayException;
import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.env.Environment;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Map;

/**
 * @Description: 初始化flyway配置 修改之后支持多数据源，当出现异常时打印日志，不影响项目启动
 *
 * @author: wangshuai
 * @date: 2024/3/12 10:03
 */
@Slf4j
@Configuration
public class FlywayConfig {

    @Autowired
    private DataSource dataSource;

    @Autowired
    private Environment environment;

    /**
     * 是否开启flyway
     */
    @Value("${spring.flyway.enabled:false}")
    private Boolean enabled;
    
    /**
     * 编码格式，默认UTF-8
     */
    @Value("${spring.flyway.encoding:UTF-8}")
    private String encoding;

    /**
     * 迁移sql脚本文件存放路径，官方默认db/migration
     */
    @Value("${spring.flyway.locations:classpath:flyway/sql/mysql}")
    private String locations;

    /**
     * 迁移sql脚本文件名称的前缀，默认V
     */
    @Value("${spring.flyway.sql-migration-prefix:V}")
    private String sqlMigrationPrefix;

    /**
     * 迁移sql脚本文件名称的分隔符，默认2个下划线__
     */
    @Value("${spring.flyway.sql-migration-separator:__}")
    private String sqlMigrationSeparator;

    /**
     * 文本前缀
     */
    @Value("${spring.flyway.placeholder-prefix:#(}")
    private String placeholderPrefix;

    /**
     * 文本后缀
     */
    @Value("${spring.flyway.placeholder-suffix:)}")
    private String placeholderSuffix;

    /**
     * 迁移sql脚本文件名称的后缀
     */
    @Value("${spring.flyway.sql-migration-suffixes:.sql}")
    private String sqlMigrationSuffixes;

    /**
     * 迁移时是否进行校验，默认true
     */
    @Value("${spring.flyway.validate-on-migrate:true}")
    private Boolean validateOnMigrate;

    /**
     * 当迁移发现数据库非空且存在没有元数据的表时，自动执行基准迁移，新建schema_version表
     */
    @Value("${spring.flyway.baseline-on-migrate:true}")
    private Boolean baselineOnMigrate;

    /**
     * 是否关闭要清除已有库下的表功能,生产环境必须为true,否则会删库，非常重要！！！
     */
    @Value("${spring.flyway.clean-disabled:true}")
    private Boolean cleanDisabled;

    @PostConstruct
    public void migrate() {
        if(!enabled){
            return;
        }

        DynamicRoutingDataSource ds = (DynamicRoutingDataSource) dataSource;
        Map<String, DataSource> dataSources = ds.getDataSources();
        dataSources.forEach((k, v) -> {
            if("master".equals(k)){
                String jdbcUrl = environment.getProperty("spring.datasource.dynamic.datasource." + k + ".url");
                if (jdbcUrl == null) {
                    return;
                }

                boolean isMySql = jdbcUrl.contains("mysql");
                boolean isPostgreSql = jdbcUrl.contains("postgresql");
                if (!isMySql && !isPostgreSql) {
                    log.warn("【数据库升级】未启用Flyway自动升级：当前数据库类型不支持（{}）", jdbcUrl);
                    return;
                }

                if (isMySql) {
                    try {
                        Flyway.configure()
                                .dataSource(v)
                                .locations(locations)
                                .encoding(encoding)
                                .sqlMigrationPrefix(sqlMigrationPrefix)
                                .sqlMigrationSeparator(sqlMigrationSeparator)
                                .placeholderPrefix(placeholderPrefix)
                                .placeholderSuffix(placeholderSuffix)
                                .sqlMigrationSuffixes(sqlMigrationSuffixes)
                                .validateOnMigrate(validateOnMigrate)
                                .baselineOnMigrate(baselineOnMigrate)
                                .cleanDisabled(cleanDisabled)
                                .load()
                                .migrate();
                        log.info("【数据库升级】MySQL Flyway 数据库版本自动升级完成");
                    } catch (FlywayException e) {
                        log.error("【数据库升级】flyway执行sql脚本失败", e);
                    }
                    return;
                }

                ensureSysRoleIndexRelationTypeVarchar(v);
                ensureSysPermissionMenuTypeInteger(v);
                ensureSysGatewayRouteTableExists(v);
                ensureSysQuartzJobTableExists(v);
                ensureSysLogTypeColumnsInteger(v);
                log.info("【数据库升级】PostgreSQL 已执行必要的字段修复");
            }
        });
    }

    private static void ensureSysRoleIndexRelationTypeVarchar(DataSource dataSource) {
        try (Connection connection = dataSource.getConnection()) {
            String type = null;
            try (PreparedStatement ps = connection.prepareStatement("""
                    SELECT data_type
                    FROM information_schema.columns
                    WHERE table_schema = current_schema()
                      AND table_name = 'sys_role_index'
                      AND column_name = 'relation_type'
                    """)) {
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        type = rs.getString(1);
                    }
                }
            }

            if (type == null) {
                return;
            }
            if (!"integer".equalsIgnoreCase(type)) {
                return;
            }

            try (Statement stmt = connection.createStatement()) {
                stmt.execute("""
                        ALTER TABLE sys_role_index
                          ALTER COLUMN relation_type TYPE varchar(20)
                          USING relation_type::varchar
                        """);
                log.info("【数据库升级】已修复字段类型：sys_role_index.relation_type integer -> varchar(20)");
            }
        } catch (SQLException e) {
            log.error("【数据库升级】修复字段类型失败：sys_role_index.relation_type", e);
        }
    }

    private static void ensureSysPermissionMenuTypeInteger(DataSource dataSource) {
        try (Connection connection = dataSource.getConnection()) {
            String type = null;
            try (PreparedStatement ps = connection.prepareStatement("""
                    SELECT data_type
                    FROM information_schema.columns
                    WHERE table_schema = current_schema()
                      AND table_name = 'sys_permission'
                      AND column_name = 'menu_type'
                    """)) {
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        type = rs.getString(1);
                    }
                }
            }

            if (type == null) {
                return;
            }
            if (!type.toLowerCase().contains("character")) {
                return;
            }

            try (Statement stmt = connection.createStatement()) {
                stmt.execute("""
                        ALTER TABLE sys_permission
                          ALTER COLUMN menu_type TYPE integer
                          USING CASE
                                  WHEN menu_type IS NULL THEN NULL
                                  WHEN menu_type ~ '^[0-9]+$' THEN menu_type::integer
                                  ELSE NULL
                                END
                        """);
                log.info("【数据库升级】已修复字段类型：sys_permission.menu_type varchar -> integer");
            }
        } catch (SQLException e) {
            log.error("【数据库升级】修复字段类型失败：sys_permission.menu_type", e);
        }
    }

    private static void ensureSysGatewayRouteTableExists(DataSource dataSource) {
        try (Connection connection = dataSource.getConnection()) {
            boolean exists = false;
            try (PreparedStatement ps = connection.prepareStatement("""
                    SELECT 1
                    FROM information_schema.tables
                    WHERE table_schema = current_schema()
                      AND table_name = 'sys_gateway_route'
                    """)) {
                try (ResultSet rs = ps.executeQuery()) {
                    exists = rs.next();
                }
            }

            if (!exists) {
                try (Statement stmt = connection.createStatement()) {
                    stmt.execute("""
                            CREATE TABLE IF NOT EXISTS sys_gateway_route (
                              id varchar(36) NOT NULL,
                              router_id varchar(50) NULL DEFAULT NULL,
                              name varchar(64) NULL DEFAULT NULL,
                              uri varchar(32) NULL DEFAULT NULL,
                              predicates text NULL,
                              filters text NULL,
                              retryable integer NULL DEFAULT NULL,
                              strip_prefix integer NULL DEFAULT NULL,
                              persistable integer NULL DEFAULT NULL,
                              show_api integer NULL DEFAULT NULL,
                              status integer NULL DEFAULT NULL,
                              create_by varchar(50) NULL DEFAULT NULL,
                              create_time timestamp NULL DEFAULT NULL,
                              update_by varchar(50) NULL DEFAULT NULL,
                              update_time timestamp NULL DEFAULT NULL,
                              sys_org_code varchar(64) NULL DEFAULT NULL,
                              del_flag integer NULL DEFAULT NULL,
                              PRIMARY KEY (id)
                            )
                            """);
                    log.info("【数据库升级】已创建缺失表：sys_gateway_route");
                }
            }

            try (Statement stmt = connection.createStatement()) {
                stmt.execute("""
                        INSERT INTO sys_gateway_route (id, router_id, name, uri, predicates, filters, status, create_by, create_time, del_flag)
                        SELECT 'jeecg-system', 'jeecg-system', 'jeecg-system', 'lb://jeecg-system',
                               '[{"args":["/sys/**","/online/**","/bigscreen/**","/jmreport/**","/druid/**","/generic/**","/actuator/**","/drag/**","/oauth2/**","/defa/**","/demo/**","/jimubi/**","/airag/**","/openapi/**"],"name":"Path"}]',
                               '[]',
                               1, 'admin', now(), 0
                        WHERE NOT EXISTS (SELECT 1 FROM sys_gateway_route WHERE id = 'jeecg-system')
                        """);
            }
        } catch (SQLException e) {
            log.error("【数据库升级】创建/初始化表失败：sys_gateway_route", e);
        }
    }

    private static void ensureSysQuartzJobTableExists(DataSource dataSource) {
        try (Connection connection = dataSource.getConnection()) {
            boolean exists = false;
            try (PreparedStatement ps = connection.prepareStatement("""
                    SELECT 1
                    FROM information_schema.tables
                    WHERE table_schema = current_schema()
                      AND table_name = 'sys_quartz_job'
                    """)) {
                try (ResultSet rs = ps.executeQuery()) {
                    exists = rs.next();
                }
            }

            if (!exists) {
                try (Statement stmt = connection.createStatement()) {
                    stmt.execute("""
                            CREATE TABLE IF NOT EXISTS sys_quartz_job (
                              id varchar(32) NOT NULL,
                              create_by varchar(32) NULL DEFAULT NULL,
                              create_time timestamp NULL DEFAULT NULL,
                              del_flag integer NULL DEFAULT NULL,
                              update_by varchar(32) NULL DEFAULT NULL,
                              update_time timestamp NULL DEFAULT NULL,
                              job_class_name varchar(255) NULL DEFAULT NULL,
                              cron_expression varchar(255) NULL DEFAULT NULL,
                              parameter varchar(255) NULL DEFAULT NULL,
                              description varchar(255) NULL DEFAULT NULL,
                              status integer NULL DEFAULT NULL,
                              PRIMARY KEY (id)
                            )
                            """);
                    log.info("【数据库升级】已创建缺失表：sys_quartz_job");
                }
            }

            try (Statement stmt = connection.createStatement()) {
                stmt.execute("""
                        INSERT INTO sys_quartz_job (id, create_by, create_time, del_flag, update_by, update_time, job_class_name, cron_expression, parameter, description, status)
                        SELECT '1966781755167879169', 'admin', TIMESTAMP '2025-09-13 16:31:26', 0, NULL, NULL,
                               'org.jeecg.modules.system.job.UserUpadtePwdJob', '0 0 0 * * ? *', NULL, '5个月未修改密码提醒', 0
                        WHERE NOT EXISTS (SELECT 1 FROM sys_quartz_job WHERE id = '1966781755167879169')
                        """);
                stmt.execute("""
                        INSERT INTO sys_quartz_job (id, create_by, create_time, del_flag, update_by, update_time, job_class_name, cron_expression, parameter, description, status)
                        SELECT '5b3d2c087ad41aa755fc4f89697b01e7', 'admin', TIMESTAMP '2019-04-11 19:04:21', 0, 'admin', TIMESTAMP '2024-03-18 14:21:35',
                               'org.jeecg.modules.message.job.SendMsgJob', '0/50 * * * * ? *', NULL, NULL, -1
                        WHERE NOT EXISTS (SELECT 1 FROM sys_quartz_job WHERE id = '5b3d2c087ad41aa755fc4f89697b01e7')
                        """);
                stmt.execute("""
                        INSERT INTO sys_quartz_job (id, create_by, create_time, del_flag, update_by, update_time, job_class_name, cron_expression, parameter, description, status)
                        SELECT 'a253cdfc811d69fa0efc70d052bc8128', 'admin', TIMESTAMP '2019-03-30 12:44:48', 0, 'admin', TIMESTAMP '2020-05-02 15:48:49',
                               'org.jeecg.modules.quartz.job.SampleJob', '0/1 * * * * ?', NULL, NULL, -1
                        WHERE NOT EXISTS (SELECT 1 FROM sys_quartz_job WHERE id = 'a253cdfc811d69fa0efc70d052bc8128')
                        """);
                stmt.execute("""
                        INSERT INTO sys_quartz_job (id, create_by, create_time, del_flag, update_by, update_time, job_class_name, cron_expression, parameter, description, status)
                        SELECT 'df26ecacf0f75d219d746750fe84bbee', NULL, TIMESTAMP '2021-06-30 16:03:09', 0, 'admin', TIMESTAMP '2020-05-02 15:40:35',
                               'org.jeecg.modules.quartz.job.SampleParamJob', '0/1 * * * * ?', 'scott', '带参测试 后台将每隔1秒执行输出日志', -1
                        WHERE NOT EXISTS (SELECT 1 FROM sys_quartz_job WHERE id = 'df26ecacf0f75d219d746750fe84bbee')
                        """);
            }
        } catch (SQLException e) {
            log.error("【数据库升级】创建/初始化表失败：sys_quartz_job", e);
        }
    }

    private static void ensureSysLogTypeColumnsInteger(DataSource dataSource) {
        try (Connection connection = dataSource.getConnection()) {
            boolean logTypeNeedsFix = false;
            boolean operateTypeNeedsFix = false;
            boolean tenantIdNeedsFix = false;
            boolean updateByMissing = true;
            boolean updateTimeMissing = true;

            try (PreparedStatement ps = connection.prepareStatement("""
                    SELECT column_name, data_type
                    FROM information_schema.columns
                    WHERE table_schema = current_schema()
                      AND table_name = 'sys_log'
                      AND column_name IN ('log_type', 'operate_type', 'tenant_id', 'update_by', 'update_time')
                    """)) {
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        String columnName = rs.getString(1);
                        String dataType = rs.getString(2);
                        if ("update_by".equalsIgnoreCase(columnName)) {
                            updateByMissing = false;
                            continue;
                        }
                        if ("update_time".equalsIgnoreCase(columnName)) {
                            updateTimeMissing = false;
                            continue;
                        }

                        boolean isCharacter = dataType != null && dataType.toLowerCase().contains("character");
                        if (isCharacter && "log_type".equalsIgnoreCase(columnName)) {
                            logTypeNeedsFix = true;
                        }
                        if (isCharacter && "operate_type".equalsIgnoreCase(columnName)) {
                            operateTypeNeedsFix = true;
                        }
                        if (isCharacter && "tenant_id".equalsIgnoreCase(columnName)) {
                            tenantIdNeedsFix = true;
                        }
                    }
                }
            }

            if (!logTypeNeedsFix && !operateTypeNeedsFix && !tenantIdNeedsFix && !updateByMissing && !updateTimeMissing) {
                return;
            }

            try (Statement stmt = connection.createStatement()) {
                if (logTypeNeedsFix) {
                    stmt.execute("""
                            ALTER TABLE sys_log
                              ALTER COLUMN log_type TYPE integer
                              USING CASE
                                      WHEN log_type IS NULL THEN NULL
                                      WHEN log_type ~ '^[0-9]+$' THEN log_type::integer
                                      ELSE NULL
                                    END
                            """);
                    log.info("【数据库升级】已修复字段类型：sys_log.log_type varchar -> integer");
                }
                if (operateTypeNeedsFix) {
                    stmt.execute("""
                            ALTER TABLE sys_log
                              ALTER COLUMN operate_type TYPE integer
                              USING CASE
                                      WHEN operate_type IS NULL THEN NULL
                                      WHEN operate_type ~ '^[0-9]+$' THEN operate_type::integer
                                      ELSE NULL
                                    END
                            """);
                    log.info("【数据库升级】已修复字段类型：sys_log.operate_type varchar -> integer");
                }
                if (tenantIdNeedsFix) {
                    stmt.execute("""
                            ALTER TABLE sys_log
                              ALTER COLUMN tenant_id TYPE integer
                              USING CASE
                                      WHEN tenant_id IS NULL THEN NULL
                                      WHEN tenant_id ~ '^[0-9]+$' THEN tenant_id::integer
                                      ELSE NULL
                                    END
                            """);
                    log.info("【数据库升级】已修复字段类型：sys_log.tenant_id varchar -> integer");
                }
                if (updateByMissing) {
                    stmt.execute("ALTER TABLE sys_log ADD COLUMN IF NOT EXISTS update_by varchar(32) NULL");
                    log.info("【数据库升级】已补齐缺失字段：sys_log.update_by");
                }
                if (updateTimeMissing) {
                    stmt.execute("ALTER TABLE sys_log ADD COLUMN IF NOT EXISTS update_time timestamp NULL");
                    log.info("【数据库升级】已补齐缺失字段：sys_log.update_time");
                }
            }
        } catch (SQLException e) {
            log.error("【数据库升级】修复字段类型失败：sys_log", e);
        }
    }
}
