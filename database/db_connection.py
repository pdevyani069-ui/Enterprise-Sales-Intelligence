from sqlalchemy import create_engine

DB_USER = "postgres"
DB_PASSWORD = "postgres"      # Replace with your actual password if different
DB_HOST = "localhost"
DB_PORT = "5433"
DB_NAME = "enterprise_sales"

engine = create_engine(
    f"postgresql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
)

try:
    connection = engine.connect()
    print("✅ Database Connected Successfully!")
    connection.close()
except Exception as e:
    print("❌ Connection Failed")
    print(e)