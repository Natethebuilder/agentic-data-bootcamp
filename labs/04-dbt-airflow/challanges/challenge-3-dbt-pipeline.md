# ❄️ Challenge 3 – Build the dbt pipeline

**Goal:** Build a native Fabric dbt job that reads the source tables, loads them into staging, builds a star schema and tests the ids in the star schema.

**Time:** ~40 minutes

```
source.customers ─► stg_customers ─► dim_customer ─┐
source.products  ─► stg_products  ─► dim_product  ─┼─► tests: ids not null + unique
source.orders    ─► stg_orders    ─► fct_sales    ─┘
```

> ⚠️ **Your F2 is small.** Run one Spark workload at a time: stop any open notebook session before you run dbt. Don't run Lab 02 or 03 notebooks at the same time.

---

## Step 1 – Create the dbt job

```text
Create a native Fabric dbt Job called dbt_lab_job in my lab workspace.
Use the dbt skill (or Microsoft Learn MCP) to check the current way to do this.
Configure it for the Fabric Lakehouse adapter (dbt-fabricspark):
- lakehouse: dbt_lab_lakehouse
- schema: dbo
- threads: 1, fail fast: on, full refresh: off
- native scheduling: disabled
Don't install dbt locally – this is a Fabric-managed job.
Show me the job's configuration afterwards and confirm which dbt Core and adapter
version the Fabric runtime uses.
```

> 💡 If Copilot can't set the adapter through the API, do it in the portal: open `dbt_lab_job` → **dbt configurations** → **Change adapter** → **Fabric Lakehouse** → `dbt_lab_lakehouse`, schema `dbo` → **Apply**.

Now create the dbt project in your codespace:

```text
Create a dbt project in the folder labs/04-dbt-airflow/dbt_lab with:
- dbt_project.yml (project name dbt_lab, profile managed by the Fabric dbt Job),
- folders models/staging and models/marts,
- a .gitignore that keeps target/, logs/ and any profiles or secrets out of git.
Keep it compatible with the Fabric Lakehouse adapter (Spark SQL, Delta tables).
```

---

## Step 2 – Read the source tables

```text
In the dbt_lab project, create models/staging/sources.yml that declares one source
called source with the tables customers, products and orders from schema source
in dbt_lab_lakehouse (the shortcuts from Challenge 2).
Use target.lakehouse for the catalog so the project works in any workspace.
Add a short description for each table and its columns.
Then package the project, upload it to dbt_lab_job and run dbt compile (or dbt parse)
to prove dbt can resolve all three sources. Wait until the run has finished
and show me the result.
```

---

## Step 3 – Load to staging

```text
Create three staging models in models/staging: stg_customers, stg_products and stg_orders.
Each model selects from its source with {{ source('source', '<table>') }} and:
- selects only the columns we need and renames them to clear snake_case names,
- casts every column to the right data type (ids, dates, decimals),
- trims strings and removes exact duplicate rows.
Materialize them as Delta tables in schema dbo.
Run dbt build --select staging in dbt_lab_job, wait until it has finished,
and show me the models built and the row count per staging table compared with the source.
```

---

## Step 4 – Build the star schema and test it

```text
Build a star schema in models/marts on top of the staging models:
- dim_customer: one row per customer, key customer_id, plus the customer attributes
- dim_product: one row per product, key product_id, plus the product attributes
- fct_sales: one row per order, key order_id, with customer_id, product_id, order date,
  quantity, unit_price and sales_amount = quantity * unit_price
Materialize all three as Delta tables in schema dbo.

Then create models/marts/schema.yml with EXACTLY this content:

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

Package the project, upload it to dbt_lab_job and run a full dbt build.
Wait until the run has finished and show me:
- the result of every model and every test (expect 6 models and 6 passing tests),
- the lineage from source to fct_sales.
If a test fails, show me the failing rows and explain the cause. Do not remove or weaken tests.
```

The `schema.yml` you should end up with:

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

🧠 **Think about it:** why test the ids in the star schema and not only in the source? What would a failing `unique` test on `fct_sales.order_id` tell you about your join logic?

### Verify the data

```text
Verify the star schema with read-only T-SQL on the SQL analytics endpoint of dbt_lab_lakehouse:
- row counts of dbo.dim_customer, dbo.dim_product and dbo.fct_sales,
- total sales_amount in dbo.fct_sales,
- the same total calculated directly from source.orders,
- sales per customer and per product.
Show the results in a table and tell me whether source and fact totals match.
```

Or check it yourself: open `dbt_lab_lakehouse` → switch to **SQL analytics endpoint** → **New SQL query**:

```sql
SELECT 'dim_customer' AS table_name, COUNT(*) AS row_count FROM dbo.dim_customer
UNION ALL SELECT 'dim_product', COUNT(*) FROM dbo.dim_product
UNION ALL SELECT 'fct_sales',   COUNT(*) FROM dbo.fct_sales;

SELECT SUM(sales_amount) AS total_sales FROM dbo.fct_sales;
```

> Tables not visible yet? Wait a minute for metadata sync and refresh.

---

## ✅ Done when
- [ ] `dbt_lab_job` exists with the Lakehouse adapter, schema `dbo`, threads 1
- [ ] dbt resolves the three sources
- [ ] `stg_customers`, `stg_products` and `stg_orders` exist with the right data types
- [ ] `dim_customer`, `dim_product` and `fct_sales` exist
- [ ] `schema.yml` matches the one above and all 6 tests pass
- [ ] The total sales in `fct_sales` match the source

## 🆘 Stuck?
- *Run "submitted" but nothing happens* → ask Copilot to poll the job instance until it's finished and show the log.
- *Source not found* → check the shortcut schema (`source`) and that the source uses `target.lakehouse` as catalog.
- *Tables in the wrong schema* → the native target uses `dbo`; don't rely on `+schema` settings.
- *Capacity busy* → stop other Spark sessions and run again.

---

**Next challenge:** [Challenge 4 - Create a semantic model](challenge-4-semantic-model.md)
