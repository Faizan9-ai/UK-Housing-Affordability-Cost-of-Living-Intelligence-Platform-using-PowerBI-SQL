
from pathlib import Path
import sys

sys.path.append(str(Path(__file__).resolve().parents[1]))

from db_connection import get_connection

conn = get_connection()
cursor = conn.cursor()

cursor.execute("DELETE FROM affordability_scores")

cursor.execute("""
    SELECT 
        hp.region_name,
        YEAR(hp.price_date) AS year,
        MONTH(hp.price_date) AS month,
        AVG(hp.average_price) AS avg_house_price,
        i.avg_monthly_income * 12 AS avg_annual_income
    FROM housing_prices hp
    JOIN regions r
        ON hp.region_name = r.region_name
    JOIN income_data i
        ON r.region_id = i.region_id
        AND YEAR(hp.price_date) = i.year
    GROUP BY hp.region_name, YEAR(hp.price_date), MONTH(hp.price_date), i.avg_monthly_income
""")

rows = cursor.fetchall()

for region_name, year, month, avg_house_price, avg_annual_income in rows:
    price_to_income_ratio = float(avg_house_price) / float(avg_annual_income)

    affordability_index = max(0, 100 - (price_to_income_ratio * 10))

    if affordability_index >= 70:
        risk_level = "Low Risk"
    elif affordability_index >= 50:
        risk_level = "Moderate Risk"
    else:
        risk_level = "High Risk"

    cursor.execute(
        "SELECT region_id FROM regions WHERE region_name = %s",
        (region_name,)
    )
    region = cursor.fetchone()

    if region:
        cursor.execute("""
            INSERT INTO affordability_scores
            (region_id, year, month, rent_to_income_ratio, affordability_index, risk_level)
            VALUES (%s, %s, %s, %s, %s, %s)
        """, (
            region[0],
            year,
            month,
            round(price_to_income_ratio, 2),
            round(affordability_index, 2),
            risk_level
        ))

conn.commit()

print(f"Calculated affordability scores for {len(rows)} records.")

cursor.close()
conn.close()