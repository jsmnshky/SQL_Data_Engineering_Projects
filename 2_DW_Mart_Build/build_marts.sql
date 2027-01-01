-- Run this script on local database: duckdb dw_marts.duckdb -c ".read build_marts.sql"
-- Run this this for MotherDuck: duckdb md:dw_marts.duckdb -c ".read build_marts.sql"

-- Step 1: Create the necessary tables in the data warehouse
.read 01_create_tables_dw.sql

-- Step 2: Load data into the tables from CSV files
.read 02_load_schema_dw.sql

-- Step 3: Create flat mart and populate it with data from the fact and dimension tables
.read 03_create_flat_mart.sql

-- Step 4: Create the skill demand mart and populate it with data from the fact and dimension tables
.read 04_create_skill_mart.sql

-- Step 5: Create the priority mart and populate it with data from the fact and dimension tables
.read 05_create_priority_mart.sql

-- Step 6: Update the priority mart with new roles and job postings
.read 06_update_priority_mart.sql