from pathlib import Path
import sys

sys.path.append(str(Path(__file__).resolve().parents[1]))




from db_connection import get_connection

income_reference_data = [
    ("London", 2015, 36000), ("London", 2016, 37200), ("London", 2017, 38500), ("London", 2018, 39800), ("London", 2019, 41500), ("London", 2020, 43000),
    ("South East", 2015, 31000), ("South East", 2016, 31800), ("South East", 2017, 32700), ("South East", 2018, 33600), ("South East", 2019, 34800), ("South East", 2020, 36000),
    ("North West", 2015, 26500), ("North West", 2016, 27200), ("North West", 2017, 27900), ("North West", 2018, 28700), ("North West", 2019, 29600), ("North West", 2020, 30500),
    ("West Midlands", 2015, 26000), ("West Midlands", 2016, 26700), ("West Midlands", 2017, 27400), ("West Midlands", 2018, 28200), ("West Midlands", 2019, 29100), ("West Midlands", 2020, 30000),
    ("East Midlands", 2015, 25500), ("East Midlands", 2016, 26200), ("East Midlands", 2017, 26900), ("East Midlands", 2018, 27600), ("East Midlands", 2019, 28500), ("East Midlands", 2020, 29400),
    ("Yorkshire and Humber", 2015, 25200), ("Yorkshire and Humber", 2016, 25900), ("Yorkshire and Humber", 2017, 26600), ("Yorkshire and Humber", 2018, 27300), ("Yorkshire and Humber", 2019, 28200), ("Yorkshire and Humber", 2020, 29100),
    ("North East", 2015, 24000), ("North East", 2016, 24700), ("North East", 2017, 25400), ("North East", 2018, 26100), ("North East", 2019, 27000), ("North East", 2020, 27800),
    ("Scotland", 2015, 27000), ("Scotland", 2016, 27800), ("Scotland", 2017, 28600), ("Scotland", 2018, 29500), ("Scotland", 2019, 30500), ("Scotland", 2020, 31500),
    ("Wales", 2015, 24500), ("Wales", 2016, 25200), ("Wales", 2017, 25900), ("Wales", 2018, 26700), ("Wales", 2019, 27600), ("Wales", 2020, 28500),
    ("Northern Ireland", 2015, 23500), ("Northern Ireland", 2016, 24200), ("Northern Ireland", 2017, 24900), ("Northern Ireland", 2018, 25700), ("Northern Ireland", 2019, 26600), ("Northern Ireland", 2020, 27500)
]

conn = get_connection()
cursor = conn.cursor()

cursor.execute("DELETE FROM income_data")

for region_name, year, annual_income in income_reference_data:
    cursor.execute(
        "SELECT region_id FROM regions WHERE region_name = %s",
        (region_name,)
    )
    region = cursor.fetchone()

    if region:
        avg_monthly_income = annual_income / 12

        cursor.execute("""
            INSERT INTO income_data
            (region_id, year, avg_monthly_income)
            VALUES (%s, %s, %s)
        """, (region[0], year, avg_monthly_income))

conn.commit()
print("Income reference data loaded successfully!")

cursor.close()
conn.close()