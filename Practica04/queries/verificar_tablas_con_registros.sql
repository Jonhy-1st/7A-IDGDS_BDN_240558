-- Conteo exacto de filas en cada tabla de db_test.
-- Las tablas que sigan vacias apareceran con filas = 0.

USE `db_test`;

SET SESSION group_concat_max_len = 65535;

SELECT GROUP_CONCAT(
         CONCAT(
           'SELECT ''', REPLACE(`TABLE_NAME`, '''', ''''''),
           ''' AS `tabla`, COUNT(*) AS `filas` FROM `',
           REPLACE(`TABLE_NAME`, '`', '``'), '`'
         )
         ORDER BY `TABLE_NAME`
         SEPARATOR ' UNION ALL '
       )
INTO @conteo_tablas_sql
FROM `information_schema`.`TABLES`
WHERE `TABLE_SCHEMA` = DATABASE()
  AND `TABLE_TYPE` = 'BASE TABLE';

PREPARE conteo_tablas_stmt FROM @conteo_tablas_sql;
EXECUTE conteo_tablas_stmt;
DEALLOCATE PREPARE conteo_tablas_stmt;

SELECT CONCAT(
         'SELECT COUNT(*) AS `tablas_vacias` FROM (',
         GROUP_CONCAT(
           CONCAT('SELECT COUNT(*) AS `filas` FROM `',
                  REPLACE(`TABLE_NAME`, '`', '``'), '`')
           ORDER BY `TABLE_NAME`
           SEPARATOR ' UNION ALL '
         ),
         ') AS conteos WHERE `filas` = 0'
       )
INTO @conteo_vacias_sql
FROM `information_schema`.`TABLES`
WHERE `TABLE_SCHEMA` = DATABASE()
  AND `TABLE_TYPE` = 'BASE TABLE';

PREPARE conteo_vacias_stmt FROM @conteo_vacias_sql;
EXECUTE conteo_vacias_stmt;
DEALLOCATE PREPARE conteo_vacias_stmt;
