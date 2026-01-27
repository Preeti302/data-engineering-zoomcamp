import pandas as pd
from sqlalchemy import create_engine

engine = create_engine(
    "postgresql://postgres:postgres@localhost:5433/ny_taxi"
)

df = pd.read_parquet("data/green_tripdata_2025-11.parquet")

df.to_sql(
    name="green_tripdata_2025_11",
    con=engine,
    if_exists="replace",
    index=False
)

print("Green taxi data ingested")