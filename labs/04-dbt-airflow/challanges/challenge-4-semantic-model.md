# ❄️ Challenge 4 – Create a semantic model

**Goal:** Put a **Direct Lake** semantic model on top of your star schema, so analysts can use it in Power BI.

**Time:** ~15 minutes

---

## Steps

### 1. Design the model

```text
Look at the tables dbo.dim_customer, dbo.dim_product and dbo.fct_sales in dbt_lab_lakehouse.
Propose a semantic model called dbt_lab_model:
- include only these three physical Delta tables, not the staging tables,
- relationships: dim_customer[customer_id] -> fct_sales[customer_id] and
  dim_product[product_id] -> fct_sales[product_id], one-to-many, single direction,
- 3 to 5 useful DAX measures (for example total sales, order count, average order value),
- which columns to hide (technical keys) and friendly display names.
Wait for my OK before creating anything.
```

### 2. Build it

```text
Create the semantic model dbt_lab_model in my lab workspace in Direct Lake mode
on dbt_lab_lakehouse, using the design we agreed on.
Use the semantic model / Power BI skills or MCP tools if available; otherwise use the
Fabric REST API with a TMDL definition. Check the current approach with Microsoft Learn MCP.
- Map every table to its physical table name with schema dbo.
- Create the relationships and measures.
- Do not switch to Import mode.
Then refresh the model and verify it with this DAX query:
EVALUATE ROW("Total Sales", [Total Sales], "Order Count", COUNTROWS('fct_sales'))
Compare the result with the totals you checked in Challenge 3.
```

> 💡 **Portal alternative:** open `dbt_lab_lakehouse` → **New semantic model** → name `dbt_lab_model` → select `dim_customer`, `dim_product` and `fct_sales` → **Confirm**. Then open the model, drag relationships in the model view and add measures with **New measure**.

### 3. Try it out
1. Open `dbt_lab_model` in the portal → **Explore this data** or **Create report**.
2. Build one visual: your main measure by a dimension attribute.

---

## ✅ Done when
- [ ] `dbt_lab_model` exists in Direct Lake mode on your `dim_`/`fct_` tables
- [ ] Relationships are one-to-many, single direction
- [ ] The model refreshes without errors
- [ ] The DAX totals match your SQL checks from Challenge 3

## 🆘 Stuck?
- *Refresh says tables don't exist / access denied* → check the table names and schema (`dbo`) in the model, and the model owner's access to the lakehouse (**Settings → Gateway and cloud connections**). Don't recreate the tables.
- *Totals don't match* → check the relationship directions and that you used the fact table, not a staging table.

---

**Next challenge:** [Challenge 5 - Schedule your pipeline with Airflow](challenge-5-airflow-schedule.md)
