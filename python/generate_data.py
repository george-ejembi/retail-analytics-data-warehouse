"""Recreate deterministic synthetic retail CSV files."""
import csv, random
from datetime import date, timedelta
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "data" / "raw"
OUT.mkdir(parents=True, exist_ok=True)
random.seed(42)

def save(filename, rows):
    with (OUT / filename).open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)

customers = [{
    "customer_id": i, "first_name": f"Customer{i}", "last_name": f"User{i}",
    "email": f"customer{i}@example.com",
    "city": random.choice(["Lagos","Abuja","Ibadan","Port Harcourt","Kano"]),
    "signup_date": (date(2023,1,1)+timedelta(days=random.randint(0,700))).isoformat()
} for i in range(1,101)]
categories = ["Electronics","Home","Fashion","Groceries","Beauty"]
products = []
for i in range(1,21):
    products.append({"product_id":i,"product_name":f"{categories[(i-1)%5]} Product {i}",
                     "category":categories[(i-1)%5],"unit_price":round(random.uniform(2500,85000),2),
                     "unit_cost":round(random.uniform(1200,60000),2)})
orders, items, payments = [], [], []
for oid in range(1,501):
    customer = random.choice(customers)
    order_date = date(2024,1,1)+timedelta(days=random.randint(0,699))
    status = random.choices(["completed","cancelled","pending"],weights=[82,10,8])[0]
    orders.append({"order_id":oid,"customer_id":customer["customer_id"],
                   "order_date":order_date.isoformat(),"status":status})
    for _ in range(random.randint(1,4)):
        product = random.choice(products)
        items.append({"order_item_id":len(items)+1,"order_id":oid,"product_id":product["product_id"],
                      "quantity":random.randint(1,4),"unit_price":product["unit_price"]})
    if status == "completed":
        payments.append({"payment_id":len(payments)+1,"order_id":oid,
                         "payment_date":(order_date+timedelta(days=random.randint(0,3))).isoformat(),
                         "payment_method":random.choice(["card","transfer","cash","wallet"]),
                         "payment_status":"paid"})
for filename, rows in [("customers.csv",customers),("products.csv",products),("orders.csv",orders),
                       ("order_items.csv",items),("payments.csv",payments)]:
    save(filename, rows)
print(f"Generated {len(customers)} customers, {len(products)} products, {len(orders)} orders, "
      f"{len(items)} order items and {len(payments)} payments.")
