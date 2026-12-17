# Challenge 3 - Build and test the star schema

**18 minutes · workshop clock 10–28**

## Why

dbt turns source data into staging models, dimensions and a fact table, then
tests the result. Write the whole project first: the lab needs **one full
build**, not separate compile or staging runs.

## 1. Write and deploy the project

```text
Use the dbt skills and my workspace. Create or reuse dbt_lab_job for
dbt_lab_lakehouse, schema dbo, with the full Lakehouse profile and the command:
build, threads 1, fail fast, no full refresh, native schedule off.

Write the project in labs/04-dbt-airflow/dbt_lab:
- dbt_project.yml: name and profile dbt_lab
- models/staging/sources.yml: source "source", schema source, database
  "{{ target.lakehouse }}", with customers, products and orders
- stg_customers, stg_products, stg_orders: explicit columns and casts, trimmed
  strings, exact duplicates removed
- dim_customer, dim_product: key plus attributes
- fct_sales: one row per order with customer_id, product_id, order_date,
  quantity, unit_price (from stg_products) and sales_amount, as decimal(18,2)
- models/marts/schema.yml: exactly the tests below
All six models are Delta tables in dbo, linked with ref(). Show me the SQL,
then upload all nine files to the job and read them back.
```

Use this exact `models/marts/schema.yml`:

```yaml
version: 2

models:
  - name: dim_customer
    columns:
      - name: customer_id
        tests: [not_null, unique]
  - name: dim_product
    columns:
      - name: product_id
        tests: [not_null, unique]
  - name: fct_sales
    columns:
      - name: order_id
        tests: [not_null, unique]
```

## 2. Run once and verify

```text
Submit one build of dbt_lab_job and poll it to the end. Show the dbt version
and the six models and six tests from run_results.json. Then, through my SQL
endpoint, show the table counts, orphan fact keys, and fact sales versus
source sales.
```

The build takes about 5 minutes. Meanwhile, review the generated SQL. Don't
start other compute.

## See that it worked

Open **dbt_lab_job → run results**, then your Lakehouse's **SQL analytics endpoint**.

- One completed build: **6 successful models + 6 passing tests**.
- Counts reconcile to **5 customers / 5 products / 10 orders**, with no orphan
  fact keys.
- Fact sales and source sales are both **6423.00**.

A failed test means the data or SQL is wrong. Inspect the failing rows; never
weaken the tests.

**Think:** what join mistake could make the fact's `unique` test fail?

**Next:** [Challenge 4](challenge-4-semantic-model.md)
