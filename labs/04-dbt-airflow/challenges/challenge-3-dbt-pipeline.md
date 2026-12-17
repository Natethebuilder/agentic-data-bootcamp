# Challenge 3 - Build and test the star schema

**18 minutes · workshop clock 10–28**

## Why

dbt turns source data into reusable staging models, dimensions and a fact table, then tests the result. Generate the complete project first; the core path needs **one full build**, not separate compile and staging runs.

## Prompt

```text
Use the dbt skills and my resolved workspace. Reuse dbt_lab_job or, if missing,
create it: it must target dbt_lab_lakehouse with the Lakehouse adapter and schema dbo.
Never replace unrelated items.
Check execution permission and existing runs before submitting; don't elevate roles.

Create/review the project in labs/04-dbt-airflow/dbt_lab without overwriting
unrelated existing work:
- dbt_project.yml: name/profile dbt_lab, config-version 2
- sources.yml: source name/schema source, database "{{ target.lakehouse }}",
  explicitly declaring customers, products and orders with column descriptions
- stg_customers, stg_products, stg_orders: explicit columns, correct casts,
  trimmed strings and exact-duplicate removal; don't silently drop bad rows
- dim_customer and dim_product: keys plus descriptive attributes
- fct_sales: one row per order_id, customer_id, product_id, order_date, quantity,
  unit_price and sales_amount, cast to decimal(18,2)
Use ref() dependencies. Join stg_orders to stg_products for unit_price;
prove this join neither multiplies nor loses orders. Keep attributes in dimensions.
Materialize all six models as Delta tables in dbo; no custom +schema settings.
Use EXACTLY the six key tests in the YAML below.
Ignore target/, logs/, profiles and secrets in git. No local profiles.yml/dbt install.

Retrieve the complete job definition; preserve its actual content-part name,
.platform, unknown settings and all project parts. Deploy all nine project files
together and read them back. ZIP alternative: dbt_project.yml at the archive root.
Save unfiltered build, threads 1, failFast true, fullRefresh false, native schedule off.
Clear select/exclude/selectorName. Inspect active runs and owned Spark sessions first.
Submit once using a supported authorized route; save the run ID.
Poll every 30 seconds or longer Retry-After until terminal; never duplicate a run.

Show actual runtime versions and all results: six models and six passing tests.
Inspect manifest lineage and source resolution. Query staging/mart counts,
foreign-key anti-joins and source-versus-fact sales through the SQL endpoint.
Explain any deduplication difference. Don't claim success from HTTP 202.
```

Use this exact test content in `models/marts/schema.yml`:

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

## See that it worked

Open **dbt_lab_job → run results**, then your Lakehouse's **SQL analytics endpoint**.

- A completed build shows **6 successful models + 6 passing tests**.
- Staging and mart counts reconcile to **5 customers / 5 products / 10 orders**.
- Fact sales and the source orders→products calculation both give **6423.00**.
- No orphan fact keys; the saved job remains an **unfiltered build**.

**Think:** what join mistake could make the fact's `unique` test fail?

While the build runs, review generated SQL, draft the [Airflow DAG](challenge-5-airflow-schedule.md) or create its [workspace-identity connection](challenge-5-airflow-schedule.md#1-create-the-airflow-item-and-attach-its-connection) (step 1 only; it uses no compute). Don't create the Airflow item or start another compute workload. On a failure, inspect its exact error and rows—never weaken the tests. See [F2 safety](README.md#work-safely-on-your-f2).

**Next:** [Challenge 4](challenge-4-semantic-model.md)
