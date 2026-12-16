# Challenge 4 - Make the data useful to analysts

**7 minutes · workshop clock 28–35**

## Why

A semantic model adds business measures and dimension filtering without copying descriptions into the fact.

## Prompt

```text
Challenge 3's build and SQL checks must pass first; finish/stop owned idle Spark
sessions before refreshing a model. Use my participant workspace, not DBTSource.

Inspect existing dbt_lab_model before creating/updating it.
Create Direct Lake on OneLake over dbo.dim_customer, dbo.dim_product, dbo.fct_sales
in dbt_lab_lakehouse, excluding staging. Keep physical column mappings intact.
Create two active one-to-many, single-direction relationships:
dim_customer.customer_id -> fct_sales.customer_id
dim_product.product_id -> fct_sales.product_id.
Use the verified unique dimension keys/no-orphan checks.
Add Total Sales = SUM('fct_sales'[sales_amount]); hide technical keys.
Show the proposed relationships and measure for review before applying.

Use supported modeling tools or a validated complete TMDL REST definition.
If unavailable, guide me through the portal; don't claim the dbt skills can model.
Verify directLake partitions and the intended source/owner access.
Refresh/frame once, wait for terminal success, then execute:
EVALUATE ROW("Total Sales", [Total Sales], "Order Count", COUNTROWS('fct_sales'))
Compare with SQL. Also filter to one customer/product and compare with SQL.
If a step cannot be executed or fails, report it as incomplete.
```

**Portal alternative:** Lakehouse → **New semantic model** → `dbt_lab_model` → **Direct Lake on OneLake** → select the three `dbo` mart tables. In model view, add the two relationships and **New measure**. Use **DAX query view** for verification if exposed.

## See that it worked

- Successful refresh; DAX returns **6423.00** and **10** orders.
- In **Explore this data**, put Total Sales by product and filter to a customer.
- Both the overall and filtered results match SQL; clear the filter to check again.

**Think:** can the grand total be right while a relationship is missing?

No saved report or additional measures are required. If DAX execution is unavailable, record that verification gap rather than presenting a visual as a completed DAX check.

**Next:** [Challenge 5](challenge-5-airflow-schedule.md)
