/*
===============================================================================
DDL Script: Create Gold Views
===============================================================================
Script Purpose:
    This script creates (or alters) views for the Gold layer in the data warehouse.
    The Gold layer represents the final dimension and fact views (Star Schema)
    ready for analytics and reporting.

Note:
    Make sure the active database in SSMS is set to your Data Warehouse database
    before executing this script.
===============================================================================
*/

-- =============================================================================
-- Create Dimension: gold.dim_customers
-- =============================================================================
CREATE OR ALTER VIEW gold.dim_customers AS
SELECT
    ROW_NUMBER() OVER (ORDER BY ci.cst_id) AS customer_key,
    ci.cst_id                              AS customer_id,
    ci.cst_key                             AS customer_number,
    ci.cst_firstname                       AS first_name,
    ci.cst_lastname                        AS last_name,
    CASE
        WHEN ci.cst_gndr != 'n/a' THEN ci.cst_gndr -- CRM is the master for gender info
        ELSE COALESCE(ca.gen, 'n/a')               -- Fallback to ERP data
    END                                    AS gender,
    ci.cst_marital_status                  AS marital_status,
    ca.bdate                               AS birthdate,
    la.cntry                               AS country
    -- ,ci.cst_create_date                 AS create_date -- Uncomment if available in Silver
FROM silver.crm_cust_info ci
LEFT JOIN silver.erp_cust_az12 ca
    ON ca.cid = ci.cst_key
LEFT JOIN silver.erp_loc_a101 la
    ON la.cid = ci.cst_key;
GO

-- =============================================================================
-- Create Dimension: gold.dim_products
-- =============================================================================
CREATE OR ALTER VIEW gold.dim_products AS
SELECT
    ROW_NUMBER() OVER (ORDER BY cpi.prd_start_dt, cpi.prd_key) AS product_key,
    cpi.prd_id                                                 AS product_id,
    cpi.prd_key                                                AS product_number,
    cpi.prd_nm                                                 AS product_name,
    cpi.cat_id                                                 AS category_id,
    ecg.cat                                                    AS category,
    ecg.subcat                                                 AS sub_category,
    ecg.maintenance                                            AS maintenance,
    cpi.prd_cost                                               AS product_cost,
    cpi.prd_line                                               AS product_line,
    cpi.prd_start_dt                                           AS start_date
FROM silver.crm_prd_info cpi
LEFT JOIN silver.erp_px_cat_g1v2 ecg
    ON ecg.id = cpi.cat_id
WHERE cpi.prd_end_dt IS NULL; -- Filter out all historical data
GO

-- =============================================================================
-- Create Fact Table: gold.fact_sales
-- =============================================================================
CREATE OR ALTER VIEW gold.fact_sales AS
SELECT
    sd.sls_ord_num   AS order_number,
    pr.product_key   AS product_key,
    cu.customer_key  AS customer_key,
    sd.sls_order_dt  AS order_date,
    sd.sls_ship_dt   AS shipping_date,
    sd.sls_due_dt    AS due_date,
    sd.sls_sales     AS sales_amount,
    sd.sls_quantity  AS quantity,
    sd.sls_price     AS price
FROM silver.crm_sales_details sd
LEFT JOIN gold.dim_products pr
    ON sd.sls_prd_key = pr.product_number
LEFT JOIN gold.dim_customers cu
    ON sd.sls_cust_id = cu.customer_id;
GO
