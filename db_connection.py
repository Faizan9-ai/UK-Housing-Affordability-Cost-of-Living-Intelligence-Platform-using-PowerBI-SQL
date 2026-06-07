
import os
import mysql.connector
from dotenv import load_dotenv

load_dotenv()

def get_connection():
    try:
        connection = mysql.connector.connect(
            host=os.getenv("DB_HOST"),
            user=os.getenv("DB_USER"),
            password=os.getenv("DB_PASSWORD"),
            database=os.getenv("DB_NAME"),
            port=int(os.getenv("DB_PORT", 3306))
        )

        if connection.is_connected():
            print("✅ Connected to MySQL database successfully!")
            return connection

    except mysql.connector.Error as error:
        print(f"❌ MySQL connection failed: {error}")
        return None


if __name__ == "__main__":
    conn = get_connection()

    if conn:
        cursor = conn.cursor()
        cursor.execute("SHOW TABLES;")

        print("\nTables in database:")
        for table in cursor.fetchall():
            print(table[0])

        cursor.close()
        conn.close()