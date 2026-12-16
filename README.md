# Procurement & Supply Chain BI

**A Bachelor's Degree Project**

## Project Overview

This project aims to design and implement an analytical dashboard system for monitoring the procurement process and supply chain.

The system will provide a sample environment for recording, tracking, and analyzing procurement activities, from purchase requests to purchase orders and warehouse receipts.

Synthetic data will be used throughout the project.

## Technology Stack

- **Database:** SQL Server 2019
- **Backend:** Python, FastAPI
- **Frontend:** React, JavaScript, HTML, CSS
- **Business Intelligence:** Power BI
- **Data Analysis:** T-SQL, SQL Views
- **Machine Learning:** Python, Scikit-learn

## System Architecture

React → FastAPI → SQL Server → Power BI

## Main Features

- Purchase request management
- Purchase order management
- Domestic and foreign procurement workflows
- Customs and clearance tracking for foreign purchases
- Warehouse receipt tracking
- Analytical dashboards and procurement KPIs
- Basic machine learning model for purchase order delay risk prediction

## Repository Structure

```text
Procurement-Supply-Chain-BI/
├── Database/
│   └── Scripts/
│       ├── 00_CreateDatabase.sql
│       ├── 01_CreateDatabaseObjects.sql
│       └── 02_InitialData.sql
├── .gitignore
└── README.md
```

## Project Status

**In Progress**

The initial database schema and seed data scripts have been prepared. Backend, frontend, dashboards, and machine learning components will be developed in subsequent stages.

## Disclaimer

This is an academic sample project. It uses synthetic data and is not intended to function as a complete enterprise resource planning (ERP) system.