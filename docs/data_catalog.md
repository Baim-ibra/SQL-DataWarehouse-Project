# Data Catalog for Gold Layer

## Overview
The Gold Layer is a business-level data representation designed with a **Star Schema** model for analytical and reporting use cases. It consists of **dimension tables** (`gold.dim_customers` and `gold.dim_products`) that store descriptive attributes, and a **fact table** (`gold.fact_sales`) that stores sales transaction metrics. Both dimension tables connect to `gold.fact_sales` in a one-to-many (1:N) relationship via their respective *surrogate keys* (`customer_key` and `product_key`).

---

### 1. **gold.dim_customers**
- **Purpose:** Stores customer details enriched with demographic and geographic data.
- **Columns:**

| Column Name     | Data Type    | Description                                                                                             |
|-----------------|--------------|---------------------------------------------------------------------------------------------------------|
| customer_key    | BIGINT       | Surrogate key that uniquely identifies each customer record in the dimension table.                     |
| customer_id     | INT          | Unique internal numerical identifier assigned to each customer from the source system.                  |
| customer_number | NVARCHAR(50) | Alphanumeric business reference code for the customer, used for tracking back to the source system.     |
| first_name      | NVARCHAR(50) | The customer's first name, as recorded in the system.                                                   |
| last_name       | NVARCHAR(50) | The customer's last name or family name.                                                                |
| gender          | NVARCHAR(50) | The customer's gender (e.g., `'Male'`, `'Female'`, `'n/a'`).                                            |
| country         | NVARCHAR(50) | The customer's country of residence (e.g., `'Australia'`).                                              |
| marital_status  | NVARCHAR(50) | The customer's marital status (e.g., `'Married'`, `'Single'`).                                          |
| birthdate       | DATE         | The customer's date of birth in `YYYY-MM-DD` format (e.g., `1971-10-06`).                               |


---

### 2. **gold.dim_products**
- **Purpose:** Provides product catalog information along with its attributes and category hierarchy.
- **Columns:**

| Column Name    | Data Type    | Description                                                                                                 |
|----------------|--------------|-------------------------------------------------------------------------------------------------------------|
| product_key    | BIGINT       | Surrogate key that uniquely identifies each product record in the product dimension table.                  |
| product_id     | INT          | Unique internal numerical identifier assigned to the product for system tracking and referencing.           |
| product_number | NVARCHAR(50) | Structured alphanumeric code representing the product for categorization or inventory.                      |
| product_name   | NVARCHAR(50) | Descriptive name of the product, including key details such as type, color, and size.                       |
| category_id    | NVARCHAR(50) | Unique identifier for the product's category, linking to its high-level classification.                     |
| category       | NVARCHAR(50) | Broader classification of the product (e.g., `'Bikes'`, `'Components'`) to group similar items.             |
| sub_category   | NVARCHAR(50) | More detailed classification of the product under `category`, such as product type.                         |
| maintenance    | NVARCHAR(50) | Indicator of whether the product requires maintenance (e.g., `'Yes'`, `'No'`).                              |
| product_cost   | INT          | The cost or base price of the product, measured in whole currency units.                                    |
| product_line   | NVARCHAR(50) | The specific product line or series (e.g., `'Road'`, `'Mountain'`).                                         |
| start_date     | DATE         | The effective date when the product became available for sale or use, in `YYYY-MM-DD` format.               |

---

### 3. **gold.fact_sales**
- **Purpose:** Stores sales transaction data for business analysis.
- **Columns:**

| Column Name   | Data Type    | Description                                                                                                                               |
|---------------|--------------|-------------------------------------------------------------------------------------------------------------------------------------------|
| order_number  | NVARCHAR(50) | Alphanumeric identifier for the sales order (e.g., `'SO54496'`); may appear in multiple rows if the order contains multiple items.        |
| product_key   | BIGINT       | Surrogate key (*foreign key*) linking the transaction to `gold.dim_products`.                                                             |
| customer_key  | BIGINT       | Surrogate key (*foreign key*) linking the transaction to `gold.dim_customers`.                                                            |
| order_date    | DATE         | The date when the order was placed (`YYYY-MM-DD`).                                                                                        |
| shipping_date | DATE         | The date when the order was shipped to the customer (`YYYY-MM-DD`).                                                                       |
| due_date      | DATE         | The due date for order delivery (`YYYY-MM-DD`).                                                                                           |
| sales_amount  | INT          | Total sales value per line item, in whole currency units (e.g., `25`).                                                                    |
| quantity      | INT          | Number of product units ordered for the line item (e.g., `1`).                                                                            |
| price         | INT          | Price per unit of the product for the line item, in whole currency units (e.g., `25`).                                                    |