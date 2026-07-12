import pandas as pd
from sqlalchemy import create_engine

# -----------------------------
# PostgreSQL Connection
# -----------------------------
engine = create_engine(
    "postgresql://postgres:postgres@localhost:5433/enterprise_sales"
)

# -----------------------------
# Read Clean CSV
# -----------------------------
df = pd.read_csv("data/processed/clean_sales.csv")

print(f"Dataset Loaded Successfully: {len(df)} records")

# -----------------------------
# Convert Date Columns
# -----------------------------
df["order_date"] = pd.to_datetime(df["order_date"])
df["ship_date"] = pd.to_datetime(df["ship_date"])

# -----------------------------
# Load into PostgreSQL
# -----------------------------
df.to_sql(
    "sales_data",
    engine,
    if_exists="replace",
    index=False
)

print("✅ Data Imported Successfully into PostgreSQL!")