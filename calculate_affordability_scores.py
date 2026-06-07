
from db_connection import get_connection

conn = get_connection()
cursor = conn.cursor()

cursor.execute("""
    SELECT 
        rp.region_id,
        rp.year,
        rp.month,
        rp.avg_monthly_rent,
        i.avg_monthly_income
    FROM rental_prices rp
    JOIN income_data i 
        ON rp.region_id = i.region_id 
        AND rp.year = i.year
""")

rows = cursor.fetchall()

for region_id, year, month, rent, income in rows:
    rent_to_income_ratio = (float(rent) / float(income)) * 100

    affordability_index = max(0, 100 - rent_to_income_ratio)

    if affordability_index >= 70:
        risk_level = "Low Risk"
    elif affordability_index >= 50:
        risk_level = "Moderate Risk"
    else:
        risk_level = "High Risk"

    cursor.execute("""
        INSERT INTO affordability_scores
        (region_id, year, month, rent_to_income_ratio, affordability_index, risk_level)
        VALUES (%s, %s, %s, %s, %s, %s)
    """, (
        region_id,
        year,
        month,
        round(rent_to_income_ratio, 2),
        round(affordability_index, 2),
        risk_level
    ))

conn.commit()

print("Affordability scores calculated successfully!")

cursor.close()
conn.close()