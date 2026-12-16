# Challenge 2 - Connect the shared source

**7 minutes · workshop clock 3–10**

## Why

One **schema shortcut** exposes shared source tables without copying them. Your dbt models will write their own curated Delta tables later.

## Prompt

```text
Use my resolved agentic-data-labuser workspace; keep DBTSource read-only.
Discover the DBTSource Lakehouse and inspect its dbo tables through SQL or OneLake,
not Spark. Show columns, types, counts and a small ordered sample:
- customers: customer_id, customer_name, segment, country
- products: product_id, product_name, category, unit_price
- orders: order_id, order_date, customer_id, product_id, quantity
Verify keys are non-null/unique and orders have no orphan customer/product IDs.
Explain the order grain and where price comes from. Calculate source total sales.
Stop and report missing data/access or a different schema; don't invent sample data.

Inspect first, then create/reuse schema-enabled dbt_lab_lakehouse in my workspace.
For REST creation use creationPayload.enableSchemas=true. Wait for its SQL endpoint.
Create ONE schema shortcut: Tables/source -> DBTSource Tables/dbo.
Do NOT first create an ordinary schema/folder named source or three table shortcuts.
Use the Shortcuts REST API: destination path "Tables", name "source";
target.oneLake has the discovered source workspaceId, itemId, path "Tables/dbo".
Reuse only an exact existing match; keep Abort on conflicts, never overwrite.
Read back the shortcut (normalize a leading slash in paths).
If OneLake lists the tables but SQL does not, request one supported SQL endpoint
refreshMetadata with recreateTables=false; inspect sync results, then retry SQL.

Query source.customers, source.products and source.orders through MY lakehouse's
SQL endpoint. Compare counts and sales with the shared source; don't copy data.
Use az rest with the explicit Fabric resource audience for Fabric API calls.
```

## See that it worked

Open **your workspace → dbt_lab_lakehouse → Tables → source**. Expand the linked schema.

- There is **one schema shortcut**, exposing customers, products and orders.
- Source and destination counts match: **5 / 5 / 10**.
- Keys and foreign keys pass; total sales is **6423.00**, calculated—not hardcoded.

**Think:** orders has no price. Why is using the product's catalog price acceptable for this sample, but not necessarily for historical sales?

**Portal alternative:** **Tables → New schema shortcut → Microsoft OneLake**, select the source Lakehouse's **dbo schema**, local name **source**. Do not select **New schema**. Name conflict or missing data? Inspect and ask; don't delete or recreate items.

**Next:** [Challenge 3](challenge-3-dbt-pipeline.md)
