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
│   ├── 02_InitialData.sql
│   └── 03_SampleData.sql
└── README.md
```

## SQL Scripts

| Script | Description |
|---|---|
| `00_CreateDatabase.sql` | Creates the `SupplyChainDB` database. |
| `01_CreateDatabaseObjects.sql` | Creates the database tables, primary keys, foreign keys, constraints, views, and triggers. |
| `02_InitialData.sql` | Inserts initial reference data into the `UnitsOfMeasure` and `Products` tables. |
| `03_SampleData.sql` | Inserts synthetic transactional data into the procurement workflow tables. |

## Database Objects

The database consists of 10 tables covering the main procurement workflow:

- `Products`
- `UnitsOfMeasure`
- `Suppliers`
- `PurchaseRequests`
- `PurchaseRequestItems`
- `PurchaseOrders`
- `PurchaseOrderItems`
- `CustomsShipments`
- `CustomsClearances`
- `WarehouseReceipts`

The database also includes SQL views and triggers to support data retrieval, reporting, and data integrity.

## Execution Order

Execute the scripts in the following order using SQL Server Management Studio (SSMS):

1. `00_CreateDatabase.sql` – Creates the database.
2. `01_CreateDatabaseObjects.sql` – Creates the database tables and related objects.
3. `02_InitialData.sql` – Inserts initial reference data.
4. `03_SampleData.sql` – Inserts synthetic transactional data.

## Initial and Sample Data

The project uses two categories of data:

### Initial Reference Data

The `02_InitialData.sql` script populates the following tables:

| Table | Number of Records |
|---|---:|
| `UnitsOfMeasure` | 3 |
| `Products` | 26 |

These records provide the initial reference data required by the procurement workflow.

### Synthetic Transactional Data

The `03_SampleData.sql` script populates the following tables:

| Table | Number of Records |
|---|---:|
| `Suppliers` | 12 |
| `PurchaseRequests` | 300 |
| `PurchaseRequestItems` | 899 |
| `PurchaseOrders` | 300 |
| `PurchaseOrderItems` | 707 |
| `CustomsShipments` | 263 |
| `CustomsClearances` | 336 |
| `WarehouseReceipts` | 1,153 |

All transactional records are synthetic and created for academic and demonstration purposes.

## Important Notes

- The scripts are designed for Microsoft SQL Server 2019.
- Execute the scripts in the specified order.
- `01_CreateDatabaseObjects.sql` should be executed on a newly created database.
- `02_InitialData.sql` and `03_SampleData.sql` are intended to populate the database after its objects have been created.
- **`03_SampleData.sql` should only be executed once** on a newly created and prepared database. Running it again on a database that already contains the sample records may result in primary key conflicts.
- The sample data is designed to demonstrate the procurement process and does not represent real business transactions.

## Database Scope

The database supports the main procurement workflow, including:

- Product and supplier information
- Purchase request registration and item tracking
- Purchase order management
- Customs shipment and clearance tracking for foreign purchases
- Warehouse receipt tracking
- Data preparation for analytical views and Power BI reporting

The database serves as the data layer for the project's planned FastAPI backend and Power BI dashboards.