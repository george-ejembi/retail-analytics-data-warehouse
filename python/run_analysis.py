"""Export BI query outputs from the PostgreSQL warehouse."""
import os
from pathlib import Path
import pandas as pd
import psycopg2
from dotenv import load_dotenv

ROOT = Path(__file__).resolve().parents[1]
load_dotenv(ROOT / ".env")
conn = psycopg2.connect(host=os.getenv("DB_HOST","localhost"), port=os.getenv("DB_PORT",5432),
    dbname=os.getenv("DB_NAME","retail_analytics"), user=os.getenv("DB_USER","postgres"),
    password=os.getenv("DB_PASSWORD"))
queries = {
 "monthly_sales": "SELECT * FROM dw.vw_monthly_sales ORDER BY year, month",
 "category_performance": "SELECT * FROM dw.vw_category_performance ORDER BY revenue DESC",
 "top_customers": "SELECT * FROM dw.vw_customer_value ORDER BY lifetime_revenue DESC LIMIT 10"
}
try:
    out = ROOT / "data" / "processed"
    out.mkdir(exist_ok=True)
    for name, sql in queries.items():
        pd.read_sql_query(sql, conn).to_csv(out / f"{name}.csv", index=False)
        print(f"Exported {name}.csv")
finally:
    conn.close()
