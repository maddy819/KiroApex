# Shorex Invoice System - Database Repository

## Schema: SBSAPEX (Oracle)

This repository contains the DDL scripts for the Shore Excursion (SHEX) invoice system database objects.

## Folder Structure

```
database/
├── tables/              - CREATE TABLE statements (130 objects)
├── indexes/             - Primary keys, unique indexes, and other indexes (156 objects)
├── constraints/         - CHECK, NOT NULL, PK, and UNIQUE constraints (78 objects)
├── foreign_keys/        - Foreign key (referential) constraints (17 objects)
├── sequences/           - Sequences for ID generation (53 objects)
├── triggers/            - All triggers: audit (AD_), before-insert-update (BIU_), etc. (71 objects)
├── functions/           - Standalone functions (55 objects)
├── procedures/          - Standalone procedures (29 objects)
├── packages/            - PL/SQL package specs and bodies (40 objects)
├── views/               - Views (32 objects)
├── materialized_views/  - Materialized views (16 objects)
├── scripts/             - One-off data fix scripts (1 object)
└── misc/                - Uncategorized objects
```

## Deployment Order

When deploying from scratch, objects should be created in this order:

1. **Sequences** - No dependencies
2. **Tables** - May reference sequences in defaults
3. **Indexes** - Depend on tables
4. **Constraints** - Depend on tables and indexes
5. **Foreign Keys** - Depend on tables (all referenced tables must exist)
6. **Views** - Depend on tables
7. **Materialized Views** - Depend on tables/views
8. **Functions** - May depend on tables
9. **Procedures** - May depend on tables and functions
10. **Packages** - May depend on all of the above
11. **Triggers** - Depend on tables, may call functions/procedures

## Key Modules

| Prefix | Module | Description |
|--------|--------|-------------|
| `SHEX_` | Shore Excursion | Core booking, tours, pricing, passengers |
| `AXAM_` | Access Management | Users, roles, applications, authentication |
| `CTEM_` | Catering/F&B | Food cost, orders, suppliers, consumption |
| `OBR_` | Onboard Revenue | Dining venues, full listing, utilities |
| `LOGGER_` | Logging | Application logging framework |
| `KAFKA_` | Kafka Integration | Event streaming for sales data |
| `TPC_` | Tour Promo | Tour promotions and bundling |

## Conventions

- All objects belong to the `SBSAPEX` schema
- Triggers prefixed with `AD_` = After Delete (audit)
- Triggers prefixed with `BIU_` = Before Insert/Update (audit stamps)
- Triggers prefixed with `BI_` = Before Insert (auto-PK from sequence)
- Files with `_CONSTRAINT` suffix = table-level constraints
- Files with `_REFCONSTRAINT` suffix = foreign keys
- Files with `_PK`, `_UK`, `_N1`, `_U1` suffixes = indexes

## Usage

```sql
-- Deploy all sequences
@database/sequences/SHEX_PARAM_SEQ.sql

-- Deploy a table and its dependencies
@database/tables/SHEX_PARAM.sql
@database/constraints/SHEX_PARAM_CONSTRAINT.sql
@database/indexes/SHEX_PARAM_PK.sql
@database/triggers/BIU_SHEX_PARAM.sql
```
