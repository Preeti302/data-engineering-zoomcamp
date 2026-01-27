import pandas as pd
from sqlalchemy import create_engine

engine = create_engine(
    "postgresql://postgres:postgres@localhost:5433/ny_taxi"
)

df = pd.read_csv("data/taxi_zone_lookup.csv")

df.to_sql(
    name="taxi_zones",
    con=engine,
    if_exists="replace",
    index=False
)

print("Taxi zones ingested")
