"""Load source CSV files into PostgreSQL raw schema."""
import os, csv
from pathlib import Path
import psycopg2
from dotenv import load_dotenv

ROOT = Path(__file__).resolve().parents[1]
load_dotenv(ROOT / ".env")
conn = psycopg2.connect(host=os.getenv("DB_HOST","localhost"), port=os.getenv("DB_PORT",5432),
    dbname=os.getenv("DB_NAME","retail_analytics"), user=os.getenv("DB_USER","postgres"),
    password=os.getenv("DB_PASSWORD"))
TABLES = {
 "customers": ("customer_id,first_name,last_name,email,city,signup_date", "customers.csv"),
 "products": ("product_id,product_name,category,unit_price,unit_cost", "products.csv"),
 "orders": ("order_id,customer_id,order_date,status", "orders.csv"),
 "order_items": ("order_item_id,order_id,product_id,quantity,unit_price", "order_items.csv"),
 "payments": ("payment_id,order_id,payment_date,payment_method,payment_status", "payments.csv")
}
try:
    with conn, conn.cursor() as cur:
        for table, (columns, filename) in TABLES.items():
            path = ROOT / "data" / "raw" / filename
            with path.open(encoding="utf-8") as f:
                reader = csv.DictReader(f)
                cols = columns.split(",")
                rows = [[row[c] for c in cols] for row in reader]
            cur.execute(f"TRUNCATE raw.{table} CASCADE")
            placeholders = ",".join(["%s"] * len(cols))
            cur.executemany(f"INSERT INTO raw.{table} ({columns}) VALUES ({placeholders})", rows)
            print(f"Loaded {len(rows)} rows into raw.{table}")
finally:
    conn.close()
