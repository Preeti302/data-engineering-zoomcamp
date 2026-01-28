# NYC Green Taxi Data Engineering Homework

This project is a reproducible local data pipeline built as part of Module 1 of the Data Engineering Zoomcamp.

It demonstrates how to:

Run PostgreSQL + pgAdmin using Docker

Ingest Parquet and CSV datasets using Python

Store data in Postgres

Analyze the data using SQL

Re-run everything easily after shutdowns or on a new machine

## Project Goal

Build a self-contained local setup that:

Loads NYC Green Taxi trip data (Nov 2025)

Loads taxi zone lookup data

Stores both in Postgres

Enables SQL-based analytics via pgAdmin

Can be cloned and run anywhere

## Project Structure
ny-taxi-homework/
│
├── docker-compose.yml        # Postgres + pgAdmin services
├── ingest_parquet.py         # Loads Green Taxi parquet data
├── ingest_zones.py           # Loads taxi zone lookup CSV
├── requirements.txt          # Python dependencies
├── README.md                 # Project documentation
│
├── data/
│   ├── green_tripdata_2025-11.parquet
│   └── taxi_zone_lookup.csv
│
└── sql/
    └── homework_queries.sql  # SQL queries answering homework questions

## Architecture Overview
High-level flow
┌────────────────────────┐
│   NYC Taxi Datasets    │
│  (Parquet / CSV files) │
└───────────┬────────────┘
            │
            ▼
┌────────────────────────┐
│   Python Ingestion     │
│  (pandas + SQLAlchemy) │
└───────────┬────────────┘
            │
            ▼
┌────────────────────────┐
│      PostgreSQL        │
│   (Docker container)   │
│     Database: ny_taxi  │
└───────────┬────────────┘
            │
            ▼
┌────────────────────────┐
│        pgAdmin         │
│  (Browser-based UI)    │
│   SQL analysis & QA    │
└────────────────────────┘

## Why this setup works well

Docker removes local environment issues

Postgres stores structured data

pgAdmin allows visual inspection + SQL queries

Python handles ingestion cleanly and repeatably

## Prerequisites

Make sure you have:

Docker & Docker Compose

Python 3.9+

VS Code (recommended)

## How to Run the Project

1. Start Docker services
docker-compose up -d


This starts:

PostgreSQL (port 5433)

pgAdmin (port 8080)

Check containers:

docker ps

2. Set up Python environment (recommended)
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

3. Ingest the datasets
python ingest_parquet.py
python ingest_zones.py

This creates two tables in Postgres:

green_tripdata_2025_11

taxi_zones

4. Open pgAdmin

Open browser:

http://localhost:8080


Login:

Email: pgadmin@pgadmin.com

Password: pgadmin

Add a new server:

Host: postgres

Port: 5432

Username: postgres

Password: postgres

Database: ny_taxi

## SQL Analysis

All homework SQL queries are saved in:

sql/homework_queries.sql

Example queries include:

Trips with distance ≤ 1 mile

Pickup day with longest trip distance

Pickup zone with highest total revenue

Drop-off zone with largest tip from East Harlem North

This makes results reproducible and auditable.

## Restarting the Project Later

Even after shutdowns or restarts:

docker-compose up -d
source .venv/bin/activate
python ingest_parquet.py
python ingest_zones.py

## What This Project Demonstrates

Dockerized databases

Local data pipelines

Python-based ingestion

SQL analytics

Clean project structure

Production-style reproducibility