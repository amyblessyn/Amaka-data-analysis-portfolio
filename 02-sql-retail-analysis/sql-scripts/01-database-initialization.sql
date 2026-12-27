
-- PROJECT: RetailIntel SQL
-- AUTHOR: Amaka Blessing Ejibendu
-- PURPOSE: Retail Sales and Customer Intelligence

CREATE DATABASE IF NOT EXISTS retailintel_sql
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE retailintel_sql;

SELECT
    DATABASE() AS active_database,
    VERSION() AS mysql_version,
    NOW() AS initialized_at;
