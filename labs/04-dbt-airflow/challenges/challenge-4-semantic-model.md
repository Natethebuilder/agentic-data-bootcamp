# Challenge 4 - Make the data useful to analysts

**7 minutes · workshop clock 28–35**

## Why

A semantic model adds business measures and filtering by dimension, without
copying descriptions into the fact.

## Prompt

```text
Challenge 3 must have passed; stop my idle Spark sessions first.
Create or reuse dbt_lab_model: Direct Lake on OneLake over dbo.dim_customer,
dbo.dim_product and dbo.fct_sales in dbt_lab_lakehouse, without staging tables.
Add two active one-to-many, single-direction relationships:
dim_customer.customer_id -> fct_sales.customer_id
dim_product.product_id -> fct_sales.product_id
Add Total Sales = SUM('fct_sales'[sales_amount]) and hide the keys.
Show me the plan first. Then refresh once and run
EVALUATE ROW("Total Sales", [Total Sales], "Order Count", COUNTROWS('fct_sales'))
plus one query filtered to a customer, and compare both with SQL.
If you can't model or run DAX here, guide me through the portal.
```

**Portal alternative:** Lakehouse → **New semantic model** → `dbt_lab_model` →
**Direct Lake on OneLake** → the three `dbo` mart tables. Add the two
relationships in model view and the measure with **New measure**.

## See that it worked

- The refresh succeeded; DAX returns **6423.00** and **10** orders.
- In **Explore this data**, Total Sales by product changes when you filter to a
  customer, and matches SQL.

**Think:** can the grand total be right while a relationship is missing?

**Next:** [Challenge 5](challenge-5-airflow-schedule.md)
