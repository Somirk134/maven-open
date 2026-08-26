#!/usr/bin/env python3
"""Remove runtime/test seed data from maven-open.sql while keeping core init data."""

import re
from pathlib import Path

SQL_PATH = Path(__file__).resolve().parents[1] / "sql" / "maven-open.sql"

CLEAR_TABLES = {
    "sys_api_log",
    "sys_job_log",
    "sys_logininfor",
    "sys_oper_log",
    "sys_oss",
    "tb_user",
    "tb_user_follow",
    "tb_user_collection",
    "tb_user_device",
    "tb_chat_message",
    "tb_chat_session",
}

ADMIN_USER_INSERT = (
    "INSERT INTO `sys_user` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', "
    "'超级管理员', '系统管理员', 'admin@mavenopen.com', NULL, NULL, NULL, 0, NULL, 1, 1, "
    "0, NULL, NULL, NULL, '系统默认超级管理员', '2025-06-25 16:34:16', "
    "'2025-06-25 16:34:16', 1, NULL, 0, NULL);\n"
)

JOB_INSERT = (
    "INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', "
    "'mavenOpenTask.ryNoParams', '0 0 2 * * ?', '3', '1', '1', "
    "'示例任务，默认暂停。有参示例：mavenOpenTask.ryParams(\\'hello\\')', "
    "'2025-06-25 16:34:16', '2025-06-25 16:34:16', 1, NULL, 0, NULL);\n"
)

MINIO_CONFIG_INSERT = (
    "INSERT INTO `sys_oss_config` VALUES (1, 'minio', '', '', 'maven-open', '', "
    "'http://127.0.0.1:9000', 'http://127.0.0.1:9000', 0, 'us-east-1', 1, 0, NULL, "
    "'MinIO 存储配置（请按实际环境修改）', '2025-06-27 16:00:00', '2025-06-27 16:00:00', "
    "1, NULL, 0, NULL);\n"
)


def patch_config_line(line: str) -> str:
    line = line.replace("版权所有 © 成都火星网络科技有限公司 2025-2030", "Copyright © Maven Open Admin")
    line = line.replace("'mars-sign-secret'", "'maven-open-sign-secret'")
    if "'sys.watermark.enabled'" in line:
        line = re.sub(r"('sys\.watermark\.enabled', ')[01](')", r"\g<1>0\g<2>", line)
    return line


def should_skip_post_insert(line: str) -> bool:
    if re.search(r"VALUES \(\d+, 'test", line):
        return True
    # 跳过已软删除的测试岗位
    return bool(re.search(r", 1, '20\d{2}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}'\);\s*$", line) and ", 0, ''" in line)


def main() -> None:
    lines = SQL_PATH.read_text(encoding="utf-8").splitlines(keepends=True)
    output: list[str] = []
    removed: dict[str, int] = {table: 0 for table in CLEAR_TABLES}
    removed["sys_post_test"] = 0

    for line in lines:
        records_match = re.match(r"^-- Records of (\w+)", line)
        if records_match:
            output.append(line)
            continue

        insert_match = re.match(r"^INSERT INTO `(\w+)`", line)
        if insert_match:
            table = insert_match.group(1)

            if table in CLEAR_TABLES:
                removed[table] += 1
                continue

            if table == "sys_post" and should_skip_post_insert(line):
                removed["sys_post_test"] += 1
                continue

            if table == "sys_user":
                output.append(ADMIN_USER_INSERT)
                continue

            if table == "sys_job":
                output.append(JOB_INSERT)
                continue

            if table == "sys_oss_config" and "'minio'" in line:
                output.append(MINIO_CONFIG_INSERT)
                continue

            if table == "sys_config":
                output.append(patch_config_line(line))
                continue

            output.append(line)
            continue

        output.append(line)

    content = "".join(output)

    for table in CLEAR_TABLES:
        pattern = rf"(CREATE TABLE `{table}`[\s\S]*?)AUTO_INCREMENT = \d+"
        content, _ = re.subn(pattern, r"\1AUTO_INCREMENT = 1", content, count=1)

    content, _ = re.subn(
        r"(CREATE TABLE `sys_post`[\s\S]*?)AUTO_INCREMENT = \d+",
        r"\1AUTO_INCREMENT = 5",
        content,
        count=1,
    )

    SQL_PATH.write_text(content, encoding="utf-8")

    print("Removed inserts:")
    for key, value in sorted(removed.items()):
        if value:
            print(f"  {key}: {value}")
    print(f"Remaining inserts: {len(re.findall(r'^INSERT INTO', content, re.M))}")
    print(f"File size: {len(content)} bytes, lines: {content.count(chr(10)) + 1}")


if __name__ == "__main__":
    main()
