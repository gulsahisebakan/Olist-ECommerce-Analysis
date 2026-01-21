import sqlite3
import pandas as pd
from pathlib import Path

# Proje ana dizini
BASE_DIR = Path(__file__).resolve().parent.parent

# Veritabanı yolu
db_path = BASE_DIR / "olist.db"

# SQLite bağlantısı
conn = sqlite3.connect(db_path)

# CSV dosyalarının yolları
data_path = BASE_DIR / "data" / "raw"

csv_tables = {
    "orders": "olist_orders_dataset.csv",
    "customers": "olist_customers_dataset.csv",
    "order_items": "olist_order_items_dataset.csv",
    "products": "olist_products_dataset.csv"
}

# CSV'leri SQLite'a yükle
for table_name, file_name in csv_tables.items():
    csv_file = data_path / file_name
    df = pd.read_csv(csv_file)
    df.to_sql(table_name, conn, if_exists="replace", index=False)
    print(f"{table_name} tablosu yüklendi.")

conn.close()
print("Tüm tablolar başarıyla SQLite'a aktarıldı.")
