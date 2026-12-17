# Challenge 2 - Connect the shared source

**7 minutes · workshop clock 3–10**

## Why

One **schema shortcut** exposes the shared source tables without copying them.
Your dbt models write their own Delta tables later.

## Prompt

```text
Use my workspace; DBTSource is read-only.
1. Inspect DBTSource's dbo customers, products and orders through SQL or
   OneLake, not Spark: columns, counts, a small sample, key uniqueness, orphan
   order keys and total sales (quantity × product unit_price). Stop if the
   data or access is missing.
2. Create or reuse the schema-enabled dbt_lab_lakehouse and wait for its SQL
   endpoint.
3. Create ONE schema shortcut Tables/source -> DBTSource Tables/dbo, read it
   back, then refresh the SQL endpoint metadata.
4. Query source.customers, source.products and source.orders through MY SQL
   endpoint and compare counts and sales with DBTSource.
```

## See that it worked

Open **your workspace → dbt_lab_lakehouse → Tables → source**.

- There is **one schema shortcut**, exposing customers, products and orders.
- Both sides count **5 / 5 / 10**; keys are unique and orders have no orphans.
- Total sales is **6423.00**, calculated, not hardcoded.

**Think:** orders has no price. Why is the product's catalog price fine for
this sample, but not necessarily for historical sales?

**Portal alternative:** **Tables → New schema shortcut → Microsoft OneLake**,
select DBTSource's **dbo** schema and name it **source**. Don't select **New
schema**.

**Next:** [Challenge 3](challenge-3-dbt-pipeline.md)
