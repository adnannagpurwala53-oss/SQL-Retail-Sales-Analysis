# Schema Design — Retail Sales Analysis

## Tables

### customers
| Column | Type | Notes |
|---|---|---|
| customer_id | INTEGER | Primary Key |
| customer_name | TEXT | |
| city | TEXT | |
| signup_date | DATE | |

### products
| Column | Type | Notes |
|---|---|---|
| product_id | INTEGER | Primary Key |
| product_name | TEXT | |
| category | TEXT | |
| price | DECIMAL | |

### sales
| Column | Type | Notes |
|---|---|---|
| sale_id | INTEGER | Primary Key |
| customer_id | INTEGER | Foreign Key → customers |
| product_id | INTEGER | Foreign Key → products |
| quantity | INTEGER | |
| sale_date | DATE | |

## Relationships
- One customer can have many sales (1-to-many)
- One product can appear in many sales (1-to-many)