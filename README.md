# NYC Taxi Homework

This project ingests Green Taxi data into Postgres using Docker and Python.

## How to run

```bash
docker-compose up -d
python ingest_parquet.py
python ingest_zones.py
