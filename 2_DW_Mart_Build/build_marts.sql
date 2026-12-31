-- Step 1: Create the necessary tables in the data warehouse
.read 01_create_tables_dw.sql

-- Step 2: Load data into the tables from CSV files
.read 02_load_schema_dw.sql

-- Step 3: Create flat mart schema and populate it with data from the fact and dimension tables
.read 03_load_data_dw.sql