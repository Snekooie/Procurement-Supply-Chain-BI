# Database

This directory contains the SQL Server database scripts for the Procurement & Supply Chain BI project.

## Database Information

- **Database Name:** `SupplyChainDB`
- **Database Engine:** Microsoft SQL Server 2019
- **Management Tool:** SQL Server Management Studio (SSMS)

## Directory Structure

```text
Database/
├── Scripts/
│   ├── 00_CreateDatabase.sql
│   ├── 01_CreateDatabaseObjects.sql
│   └── 02_InitialData.sql
└── README.md
```

## SQL Scripts

| Script | Description |
|---|---|
| `00_CreateDatabase.sql` | Creates the `SupplyChainDB` database. |
| `01_CreateDatabaseObjects.sql` | Creates database tables, views, primary keys, foreign keys, and constraints. |
| `02_InitialData.sql` | Inserts initial data into the `Products` and `UnitsOfMeasure` tables. |

## Execution Order

Execute the scripts in the following order:

1. `00_CreateDatabase.sql`
2. `01_CreateDatabaseObjects.sql`
3. `02_InitialData.sql`

Run each script using SQL Server Management Studio (SSMS).

## Important Notes

- The scripts are designed for Microsoft SQL Server 2019.
- The schema script should be executed on a newly created, empty database.
- Do not execute the schema script repeatedly on a database that already contains the project objects.
- Initial data currently includes products and units of measurement.
- The project uses synthetic data for academic and demonstration purposes.

## Database Scope

The database supports the main procurement workflow, including:

- Products and suppliers
- Purchase requests and request items
- Purchase orders and order items
- Customs and clearance information
- Warehouse receipts

The database structure is developed to support subsequent backend development and Power BI reporting.