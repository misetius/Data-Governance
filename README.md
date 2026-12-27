# Data Governance & Data Quality Practice Project

This project combines data engineering, data quality, and data governance in a practical learning environment. The goal is to work with synthetic (fictional) customer, product, and order data in a locally hosted PostgreSQL database, transform the data using dbt, and document data quality, ownership, and lineage.


## Project Objectives
Since this is Data Governance project the focus is on: 

- Data quality: Keeping data accurate, complete, and consistent.
- Security and privacy: Controlling access, protecting sensitive records, and meeting rules like GDPR.
- Metadata and catalogs: Documenting what data exists, what terms mean, and where it comes from (lineage).
- Lifecycle and retention: Managing data from creation and storage to sharing 

For these the hands on activities will consist of these tasks:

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

## OpenMetadata & Data Governance

In this project, **OpenMetadata** acts as the metadata management, data catalog, and GDPR visibility layer. All technical descriptions, classifications, and tests are defined in code (**dbt YAML**) and automatically ingested into OpenMetadata from `manifest.json`, `catalog.json`, and `run_results.json`.

### Setup & Sync

```bash
# 1. Start the governance Postgres database first
docker compose -f docker-compose-postgres.yaml up -d

# 2. Run models, tests, and generate dbt documentation artifacts
dbt build
dbt docs generate

# 3. Start OpenMetadata (and the rest of the stack)
docker compose -f docker-compose-openmetadata.yaml up -d

```

### Data Lineage & Impact Analysis

![OpenMetadata Data Lineage](docs/images/om_lineage.png)
*End-to-end dependencies from staging models into the marts models.*

---

### GDPR, PII Tags & Data Classification

![OpenMetadata PII Tags](docs/images/om_pii_tags.png)
*Centralized view of columns tagged with `PII` or `restricted` (such as `customer_id` and `employee_id`), alongside dbt YAML descriptions and the `is_complete_data` flag.*

---

### Data Quality & dbt Test Results

![OpenMetadata Data Quality](docs/images/om_data_quality.png)
*Status of unit and data tests (`not_null`, `unique`, `relationships`) brought in from dbt's `run_results.json` into OpenMetadata's profiling and quality view.*