# Tripare DevOps Assessment

## Overview

This repository contains the solution for the Tripare AI DevOps Assessment.

The project includes:

- Terraform infrastructure for AWS
- Environment-based Terraform configuration (dev & prod)
- Docker Compose PostgreSQL setup
- Database migrations
- Seed data
- Query optimization using indexes
- Backup and Restore scripts
- GitHub Actions for Terraform validation

---

## Architecture

Internet
↓
Application Load Balancer (ALB)
↓
ECS Fargate
↓
Private RDS PostgreSQL

---

## Project Structure

```
tripare-devops-assessment
├── .github/workflows
├── database/
│   ├── migrations/
│   └── seeds/
├── infra/
│   ├── modules/
│   │   ├── network/
│   │   ├── alb/
│   │   ├── ecs/
│   │   └── rds/
│   └── envs/
│       ├── dev/
│       └── prod/
├── scripts/
├── docker-compose.yml
└── README.md
```

---

## Terraform

Commands:

```bash
terraform init
terraform fmt
terraform validate
terraform plan
```

---

## Local Database

Start PostgreSQL:

```bash
docker compose up -d
```

---

## Database Migration

```bash
docker exec -i tripare-postgres psql -U postgres -d hoteldb < database/migrations/001_create_tables.sql
```

---

## Seed Data

```bash
docker exec -i tripare-postgres psql -U postgres -d hoteldb < database/seeds/002_seed_data.sql
```

This inserts:

- 100 Hotel Bookings
- 50 Booking Events

---

## Query Optimization

Created Composite Index:

```sql
(city, created_at, org_id, status)
```

This index optimizes:

```sql
SELECT org_id, status, COUNT(*), SUM(amount)
FROM hotel_bookings
WHERE city='delhi'
AND created_at >= NOW() - INTERVAL '30 days'
GROUP BY org_id,status;
```

For the sample dataset (100 rows), PostgreSQL may choose a Sequential Scan because it is more efficient for small tables. With larger datasets, the composite index becomes beneficial.

---

## Backup

```bash
./scripts/backup.sh
```

---

## Restore

```bash
./scripts/restore.sh
```

---

## GitHub Actions

The workflow performs:

- terraform fmt
- terraform init
- terraform validate
- terraform plan

---

## Verification

Terraform

```bash
terraform validate
terraform plan
```

Database

```sql
SELECT COUNT(*) FROM hotel_bookings;
SELECT COUNT(*) FROM booking_events;
```

Expected Output:

- hotel_bookings = 100
- booking_events = 50