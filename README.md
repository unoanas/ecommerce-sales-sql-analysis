# Olist E-Commerce Analysis with SQL

A SQL analysis of ~100K orders from **Olist**, a Brazilian e-commerce marketplace (2016–2018),
answering twelve business questions about revenue, geography, payments, delivery, and customer
retention using PostgreSQL.

## Problem Statement

As an analyst for an online marketplace, identify what drives revenue, where operations
underperform, and how well the business retains customers — then recommend where to focus.

## Dataset

- **Source:** [Brazilian E-Commerce Public Dataset by Olist (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Scope:** ~99K orders across 9 related tables, Sept 2016 – Oct 2018
- **Note:** raw CSVs are not committed (see `.gitignore`); download them from the link above and
  place them in a `data/` folder to reproduce.

## Tools & Technologies

PostgreSQL · psql · VS Code (PostgreSQL extension) · dbdiagram.io

## Headline Findings

- **~R$13.2M** revenue across **96,478 delivered orders** (AOV R$137); 97% of all orders reach delivery.
- Revenue is **highly concentrated in São Paulo (~38%)**, which nonetheless has the *lowest* average order value.
- **Late deliveries collapse review scores from 4.29 to 2.57** (a 1.72-point drop) — the biggest driver of satisfaction.
- **Only 3.1% of customers ever reorder** — retention is the marketplace's largest opportunity.

Full analyst memo: **[findings.md](findings.md)**

## Approach

Twelve business questions across three difficulty tiers:

| Tier | Focus | Queries |
|------|-------|---------|
| 1 | Aggregation | 01–04 (revenue, categories, trend, order status) |
| 2 | Multi-table joins | 05–07 (reviews by category, revenue by state, payments) |
| 3 | Window functions & CTEs | 08–12 (cumulative revenue, ranked categories, MoM growth, delivery impact, retention) |

## How to Reproduce

1. Download the dataset from Kaggle and unzip the 9 CSVs into a `data/` folder.
2. Create a database: `createdb olist`
3. From the project root, load everything: `psql -U postgres -d olist -f load.sql`
   - The `order_reviews` table is loaded with `LATIN1` encoding (non-UTF-8 source characters).
4. Run the numbered query files in `sql/` in order.

## Repository Structure

```
.
├── README.md
├── findings.md          # analyst memo
├── load.sql             # schema + data load
├── data/                # CSVs (gitignored — download from Kaggle)
└── sql/                 # 01–12 analysis queries
```
