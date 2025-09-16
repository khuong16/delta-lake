# Test delta lake with kyuubi

```SQL
-- create database
CREATE DATABASE IF NOT EXISTS bronze
LOCATION 's3a://delta-lake/';
-- use database
USE bronze;
-- create table
CREATE TABLE big_table (
    id BIGINT,
    name STRING,
    age INT,
    salary DOUBLE
) USING delta;
-- dump data
INSERT INTO big_table
SELECT 
    id, 
    CONCAT('User_', id % 1000000) AS name,
    CAST(RAND() * 80 AS INT) AS age,
    ROUND(RAND() * 100000, 2) AS salary
FROM RANGE(100000000);
```


# Test delta lake with spark-sql
Start session
```
spark-sql 
```
Query test

```SQL
CREATE TABLE IF NOT EXISTS delta_table (
    id LONG
)
USING delta
LOCATION 's3a://delta-lake/delta-table';

insert into delta_table SELECT col1 as id FROM VALUES 1,2,3,4,5;

select * from delta_table;

```

# Test partition table delta lake 
```SQL
-- Setting dynamic partition mode for hive -- Only need to be set once. 
SET hive.exec.dynamic.partition.mode = nonstrict;
```

``` SQL
-- Create table with partion
create table spark_catalog.raw_table_test.partition_by_import_date (
 	id INT,
    name STRING,
    import_date DATE,
    quantity INT
)
PARTITIONED BY (import_date);

```
- Insert data into table with partition
``` SQL
-- When inserting data, it will find the right location it belongs to
INSERT INTO spark_catalog.raw_table_test.partition_by_import_date
(id, name, import_date, quantity)
VALUES(1, 'Wood', to_date('02/01/2025','dd/mm/yyyy'), 3);

INSERT INTO spark_catalog.raw_table_test.partition_by_import_date
(id, name, import_date, quantity)
VALUES(2, 'Cream', to_date('02/01/2025','dd/mm/yyyy'), 5);
```
