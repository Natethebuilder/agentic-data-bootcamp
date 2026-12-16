# ❄️ Challenge 2 – Create your lakehouse and shortcut the source tables

**Goal:** Create your own lakehouse and add **OneLake shortcuts** to the three source tables in the shared **DBTSource** lakehouse, so dbt can read them without copying data.

**Time:** ~10 minutes

---

## The source data

The **DBTSource** lakehouse contains three tables:

| Table | What it holds |
|---|---|
| `customers` | One row per customer |
| `products` | One row per product |
| `orders` | One row per order line, referring to a customer and a product |

## Why shortcuts?
A shortcut is a pointer to data in another lakehouse. Your dbt project reads the source tables **through** the shortcuts – no copies, no extra storage, and everyone works on the same source data.

---

## Steps

### 1. Explore the source

```text
Find the lakehouse called DBTSource that I have access to in Microsoft Fabric.
Tell me which workspace it is in, then show me the tables customers, products and orders:
for each table the columns, data types, row count and the first 5 rows.
Use the SQL analytics endpoint or OneLake (read-only), not a Spark session.
Also tell me which columns are the ids and how orders links to customers and products.
Do not create or change anything.
```

> 💡 Can't find DBTSource? Ask your facilitator for the workspace name.

### 2. Create your lakehouse

```text
In my lab workspace, create a schema-enabled lakehouse called dbt_lab_lakehouse.
Use the Fabric CLI (fab) or the Fabric REST API.
Then verify:
- the lakehouse exists and schemas are enabled,
- its SQL analytics endpoint has finished provisioning (connection string is not null).
Keep the workspace's default starter pool. Do not create a custom Spark pool
or change any workspace settings.
```

### 3. Create the shortcuts

```text
In dbt_lab_lakehouse, create a schema called source, and in it create OneLake table shortcuts
to the three tables in the DBTSource lakehouse:
- Tables/source/customers -> DBTSource customers
- Tables/source/products  -> DBTSource products
- Tables/source/orders    -> DBTSource orders
Use the Fabric CLI (fab ln) or the OneLake Shortcuts REST API, whichever works.
Check the current syntax with the Microsoft Learn MCP server first.
After creating them, prove they work: query the row count of source.customers,
source.products and source.orders through the SQL analytics endpoint of dbt_lab_lakehouse
and compare them with the counts in DBTSource. Do not copy any data.
```

### 4. Check in the portal
1. Open **https://app.fabric.microsoft.com** in your InPrivate window.
2. Open `dbt_lab_lakehouse` → **Tables** → **source** – the shortcuts show a 🔗 link icon.
3. Select each table to preview the data.

---

## ✅ Done when
- [ ] `dbt_lab_lakehouse` exists with schemas enabled
- [ ] Its SQL analytics endpoint is provisioned
- [ ] `source.customers`, `source.products` and `source.orders` are shortcuts to DBTSource
- [ ] The row counts through the shortcuts match DBTSource
- [ ] You know the id columns: `customer_id`, `product_id`, `order_id` (you need them in Challenge 3)

## 🆘 Stuck?
- *Access denied on DBTSource* → you need at least read access to the source lakehouse. Ask your facilitator.
- *Shortcut command fails* → ask Copilot: *"Show me the exact error, check the Learn docs for OneLake shortcuts and try the REST API instead."* Or create them in the portal: lakehouse → `...` next to **Tables** → **New shortcut** → **Microsoft OneLake** → DBTSource → select the three tables.
- *Tables not visible in the SQL analytics endpoint* → wait a minute for metadata sync and refresh.

---

**Next challenge:** [Challenge 3 - Build the dbt pipeline](challenge-3-dbt-pipeline.md)
