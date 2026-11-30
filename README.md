# Retail Analytics Data Warehouse & Business Intelligence

## Project overview
A PostgreSQL-based retail analytics warehouse built from simulated operational data. The project demonstrates relational database design, dimensional modelling, repeatable data loading, data quality checks, SQL transformations and BI-ready analytical views.

## Business problem
Retail decision-makers need a consistent view of sales performance, product contribution, customer value and payment activity. Operational files are not sufficient for reliable cross-functional reporting. This project creates a structured analytical layer for those decisions.

## Objectives
- Model customers, products, orders, order items and payments in a relational database.
- Load reproducible synthetic source data using Python.
- Apply referential-integrity and business-rule checks.
- Build a star-schema-style analytical model.
- Publish SQL views for revenue, category performance and customer analysis.

## Technology
- PostgreSQL 14+
- SQL (DDL, constraints, joins, CTEs, aggregations, window functions and views)
- Python 3.10+
- pandas and psycopg2-binary

## Repository structure
```text
retail-analytics-data-warehouse/
├── data/raw/                 # Simulated source CSV files
├── data/processed/           # Reserved for transformed extracts
├── docs/data_dictionary.md
├── python/
│   ├── generate_data.py      # Recreates deterministic sample data
│   ├── load_data.py          # Loads CSV files into PostgreSQL
│   └── run_analysis.py       # Exports analytical query results
├── results/                  # Sample outputs from included data
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_data_quality.sql
│   ├── 04_transformations.sql
│   ├── 05_analytical_views.sql
│   └── 06_business_queries.sql
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

## Data model
The operational layer contains `customers`, `products`, `orders`, `order_items` and `payments`. The dimensional layer contains `dim_customer`, `dim_product`, `dim_date` and `fact_sales`. The fact table grain is one row per order item belonging to a completed order.

## Setup
1. Install PostgreSQL and create a database named `retail_analytics`.
2. Create and activate a Python virtual environment:
   ```bash
   python -m venv venv
   # Windows: venv\Scripts\activate
   # macOS/Linux: source venv/bin/activate
   ```
3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
4. Copy `.env.example` to `.env` and update the connection values.
5. Generate the sample CSV files:
   ```bash
   python python/generate_data.py
   ```
6. Run `sql/01_create_database.sql` while connected to the default `postgres` database. Connect to `retail_analytics`, then run `sql/02_create_tables.sql`.
7. Load the operational CSVs:
   ```bash
   python python/load_data.py
   ```
8. Run the remaining SQL scripts in order: `03_data_quality.sql`, `04_transformations.sql`, `05_analytical_views.sql`, and `06_business_queries.sql`. Use `psql` or pgAdmin Query Tool.
9. Export BI query results:
   ```bash
   python python/run_analysis.py
   ```

## Example business questions
- What is completed-order revenue by month?
- Which product categories contribute the most revenue?
- Which customers generate the highest lifetime spend?
- What is the average order value?
- What share of orders are cancelled or pending?

## Data quality
The SQL checks identify duplicate primary keys, orphaned foreign keys, invalid order statuses and non-positive item quantities. Constraints are also enforced in the database schema. Example output files are included in `results/`.

## Results and reproducibility
The repository includes deterministic synthetic CSV files and sample analytical outputs. Re-running `python/generate_data.py` recreates the same sample data. The included results are reference outputs; regenerate them after changing the source data or SQL logic.

## Limitations
All records are synthetic and intended for portfolio demonstration. The project is not connected to a real retailer and does not represent actual customer or financial information.

## Author
George Ejembi  
Data Analytics | Business Intelligence | SQL & Database Engineering
