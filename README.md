# Legal Credentials & RFP Analytics (PostgreSQL)

A normalized PostgreSQL database and data-masking layer designed for law firm Business Development (BD) teams. It tracks clients, partners, closed matters, and RFP pitches while automatically preventing confidential client names and deal values from leaking into external pitch decks or dashboards.

## Business Problem
When BD teams pull past deal credentials for RFPs, querying raw matter tables risks exposing NDA-protected clients or undisclosed deal values. This project solves that at the database layer using a secure view (`vw_Safe_Pitch_Credentials`) that masks sensitive fields dynamically while preserving deal counts and practice-area metrics.

## Database Schema
The database uses 4 normalized tables with `SERIAL` primary keys and Foreign Key constraints:
* **`clients`** — Client metadata, industry, and client-level `confidentiality` flag.
* **`partners`** — Lead partner details, practice area, and office location.
* **`matters`** — Closed deals linked to `clients` and `partners`, including `deal_value`, `close_date`, and matter-level `confidentiality` flag.
* **`pitches`** — RFP pitch log tracking `pitch_date`, `fee_quotation`, and `outcome` (`Won`, `Pending`, `Lost`).

## Masking Logic (`vw_Safe_Pitch_Credentials`)
Confidentiality is enforced using `CASE WHEN` logic across both parent and child flags (`c.confidentiality = TRUE OR m.confidentiality = TRUE`):
* **Client Name:** Replaced with `'Confidential Client'` when flagged; otherwise displays the real client name.
* **Deal Value:** Returns `NULL` when flagged so the column remains `NUMERIC` for safe downstream `SUM()` aggregations without leaking undisclosed figures.

Synthetic test data verifies all three edge cases:
1. Confidential client + public matter → **Masked**
2. Public client + public matter → **Visible**
3. Public client + confidential matter → **Masked**

## Repository Structure
* `01_schema.sql` — Table definitions, data types, and Foreign Key constraints.
* `02_seed_data.sql` — Synthetic test records covering all masking edge cases and pitch outcomes.
* `03_masking_view.sql` — `vw_Safe_Pitch_Credentials` joining `matters`, `clients`, and `partners`.
* `04_kpi_queries.sql` — `GROUP BY` analytics queries for disclosed deal value by practice area and pitch fee totals by outcome.

## Sample KPI Outputs
* **Deals by Practice Area (via `vw_Safe_Pitch_Credentials`):** Aggregates total deal count alongside disclosed deal value only, keeping confidential values excluded from totals.
* **Pitches by Outcome (via `pitches`):** Summarizes pitch volume and total quoted fees across `Won`, `Pending`, and `Lost` opportunities.
