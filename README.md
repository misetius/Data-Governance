# Data Governance & Data Quality Practice Project

This project combines data engineering, data quality, and data governance in a practical learning environment. The goal is to work with synthetic customer, product, and order data in a locally hosted PostgreSQL database, transform the data using dbt, and document data quality, ownership, and lineage.


## Project Objectives
- Build staging and analytics models from raw data using dbt.
- Implement automated data quality tests.
- Document tables, columns, and business concepts.
- Generate and explore data lineage between models.
- Practice data ownership, classification, and access management.
- Explore a data catalog tool such as OpenMetadata.

## Business Context

In this fictional business scenario, data is collected from operational source systems, such as customer management, product management, and order processing systems. The data is transferred into a centralized PostgreSQL database, where it is cleaned, validated, transformed, and prepared for analytical use.

The purpose of the project is to enable reliable business reporting and analytics based on data originating from these source systems. The resulting datasets are intended to support business decision-making by providing insights into customer activity, sales performance, and product information.

To ensure that analytical results are accurate, consistent, traceable, and trustworthy, the project applies data governance and data quality practices throughout the data lifecycle. This includes defining business terms, documenting data structures, establishing data quality rules, assigning data ownership, managing access rights, and maintaining data lineage.

The project uses synthetic data and a simplified data architecture for learning and demonstration purposes.

## Documentation

Documentation is done on yml-files on the dbt folders. Since this is Data Governance project the focus is on: 

- Data quality: Keeping data accurate, complete, and consistent.

- Security and privacy: Controlling access, protecting sensitive records, and meeting rules like GDPR.

- Metadata and catalogs: Documenting what data exists, what terms mean, and where it comes from (lineage).

- Lifecycle and retention: Managing data from creation and storage to sharing 

### 1. Data Quality

In this project Data quality is kept with consistent and complete testing. Values with null will produce warning and in most of the cases save them for further investigation. Unit tests are also used for more complex logic on gdpr_tables.



