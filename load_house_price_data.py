
import pandas as pd 
from pathlib import Path
import sys

sys.path.append(str(Path(__file__).resolve().parents[1]))

from db_connection import get_connection

CSV_PATH = Path("data/raw/house_prices/UK-HPI-full-file-2020-11.csv")

columns_needed = [
    "Date",
    "RegionName",
    "AreaCode",
    "AveragePrice",
    "SalesVolume",
    "DetachedPrice",
    "SemiDetachedPrice",
    "TerracedPrice",
    "FlatPrice",
    "CashPrice",
    "MortgagePrice",
    "FTBPrice",
    "NewPrice",
    "OldPrice"
]

df = pd.read_csv(CSV_PATH, usecols=columns_needed)

df["Date"] = pd.to_datetime(df["Date"], errors="coerce")

df = df[
    (df["Date"].dt.year >= 2015) &
    (df["Date"].dt.year <= 2020)
]

df = df.dropna(subset=["Date", "RegionName", "AveragePrice"])

df = df.fillna(0)

conn = get_connection()
cursor = conn.cursor()

insert_query = """
INSERT INTO housing_prices (
    price_date,
    region_name,
    area_code,
    average_price,
    sales_volume,
    detached_price,
    semi_detached_price,
    terraced_price,
    flat_price,
    cash_price,
    mortgage_price,
    ftb_price,
    new_price,
    old_price
)
VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
"""

for _, row in df.iterrows():
    cursor.execute(insert_query, (
        row["Date"].date(),
        row["RegionName"],
        row["AreaCode"],
        float(row["AveragePrice"]),
        int(row["SalesVolume"]) if row["SalesVolume"] else 0,
        float(row["DetachedPrice"]),
        float(row["SemiDetachedPrice"]),
        float(row["TerracedPrice"]),
        float(row["FlatPrice"]),
        float(row["CashPrice"]),
        float(row["MortgagePrice"]),
        float(row["FTBPrice"]),
        float(row["NewPrice"]),
        float(row["OldPrice"])
    ))

conn.commit()

print(f"Loaded {len(df)} real UK house price records into MySQL.")

cursor.close()
conn.close()