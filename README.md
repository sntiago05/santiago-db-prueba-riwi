# TechCare Solutions Riwi S.A.S.

TechCare Solutions is a platform for managing service and work orders and its technicians, developed using **PostgreSQL**, that allows the company to organize its business information and access it easily.

## 🚀 Technologies

- PostgreSQL
- Docker
## 📁 Project Structure

```text
riwi-supply/
│
├── csv/
│   ├── branches.csv
│   ├── categories.csv
│   ├── cities.csv
│   ├── clients.csv
│   ├── equipements.csv
│   ├── services.csv
│   ├── technicians.csv
│   ├── workOrders.csv
│   
│
├── diagrams/
│   ├── der.png
│   ├── mer.png
│   ├── mer.png
│
├── scripts/
│   ├── ddl.sql
│   ├── dml.sql
│   ├── queries.sql
│   └── stored_procedure.sql
│
└── README.md
```

## 🗄️ Database

The database is fully normalized up to **Third Normal Form (3NF)**.

### Main entities

- Cities
- Technicians
- Categories
- Equipements
- Branches
- Work Orders
- Services
- Clients

### The project also includes

- Primary Keys
- Foreign Keys
- Composite Keys
- CHECK Constraints
- UNIQUE Constraints
- ENUM Types
- Functions

## 📊 Available Reports As view

1- equipements with most repairs 
2- clients who have more cost of services


## 🗂️ ERM (Entity Relation Model)
![Riwi Supply Banner](./diagrams/mer.drawio.png)
## 🛠️ Installation Guide

### Prerequisites

Before running the project, make sure you have installed:

- Docker Desktop / Docker Engine (Linux)

### 1. Extract the project

Unzip the project anywhere on your computer.

Example:

```text
C:\Projects\riwi-techcare
```

or

```text
/home/user/riwi-techcare
```

### 2. Start PostgreSQL with Docker

Open a terminal in the project root and create the PostgreSQL container.

```bash
docker run -d \
  --name riwi-postgres \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=bd_santiago_rodriguez_malecon \
  -p 5434:5432 \
  postgres:16
```

Verify the container is running:

```bash
docker ps
```

### 3. Execute the SQL scripts

Open your preferred PostgreSQL client (pgAdmin, DBeaver, DataGrip, etc.) and connect using:

| Field    | Value       |
|----------|-------------|
| Host     | localhost   |
| Port     | 5434        |
| Database | bd_santiago_rodriguez_malecon |
| User     | postgres    |
| Password | postgres    |


1. first execute ddl.sql script
2. import data from csv in your prefered client
3. exceute queries.sql

## Normalization
1. The dataset was already in first normal form, as there were no multi-valued cells or lists; however, there was a data quality issue.
2. There are no partial dependencies, since there are no composite primary keys.
3. The dataset was normalized to third normal form, which involved splitting it into separate related tables, as can be seen in the EDR. 
## 🎯 Learning Objectives
- Database Normalization (1NF, 2NF, 3NF)
- Entity Relationship Modeling
- PostgreSQL DDL & DML
- SQL Views
- SQL Reports
- Docker

## developer information
SANTIAGO ANDRES RODRIGUEZ MANZANO 
CLAN MALECON
