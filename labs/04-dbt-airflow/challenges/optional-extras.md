# Optional extras - outside the 50 minutes

Finish the core and verify Airflow shutdown first. Adapted from the [original Microsoft HOL](https://github.com/microsoft/dbt-fabric-hol/blob/main/hands-on-lab-instructions.md), plus Copilot/Airflow extensions.

Use existing logs and read-only SQL first. Any extra native dbt run needs organizer approval on the F2. Never edit DBTSource or enable two schedulers.

## 1. Inspect lineage and targeted execution

**Why:** understand what dbt builds and how to target development work.

```text
Use the successful manifest, compiled SQL and results to explain source() vs ref().
Trace order 1002 through source.orders, staging and fct_sales with read-only SQL.
Look up its dimension attributes and reconcile quantity, price and sales.
Explain compile/run/test/build and predict dbt test --select fct_sales.
Don't submit another run yet.
```

**Success:** explain the dependencies and confirm order 1002 has sales of 1200.00. With approval, test only fct_sales once and verify two passing tests; then restore/read back the unfiltered full build configuration.

## 2. Go beyond the six primary-key tests

**Why:** unique fact keys do not prove valid customer/product references.

```text
Propose relationship tests from fct_sales to both dimensions, retaining all six
core tests. Verify YAML syntax for the managed dbt version. Show equivalent
read-only anti-joins. Demonstrate an orphan with a standalone SQL CTE, not inserts.
Don't deploy or run another build yet.
```

**Success:** predict which check catches an orphan that passes unique/not_null.

## 3. Extend the semantic model

**Why:** offer reusable business measures and test filter behavior.

```text
Add Order Count and Average Order Value to my model. Justify the DAX from the
one-row-per-order grain and handle division by zero. Show sales by product,
filter to a customer, and reconcile with SQL. Keep physical mappings and Direct Lake.
```

**Success:** overall and filtered results agree with SQL. Explain why a correct grand total alone does not prove the relationships work.

## 4. Create your own skill

**Why:** compare reused guidance with your own reusable workflow (Option B), or documentation-only research (Option C).

```text
Research current official documentation and create a fabric-dbt-lakehouse skill:
native Lakehouse adapter, profiles, complete project deployment, models/tests,
run monitoring, F2 safety and Airflow handoff. Include source links and known limits.
Distinguish guidance from execution and saved metadata from proven run results.
Preserve companion references and verify discovery in this client's supported skill
location. Show the skill for review before registration. Don't create Fabric items.
```

**Success:** explain one difference from the bundled skills and verify client discovery. For Option C, produce the documented workflow without creating a skill.

## 5. Extend or compare scheduling

**Why:** decide when orchestration is worth its operational cost.

```text
While the DAG is paused and Airflow Stopped, propose a daily 06:00 UTC schedule
and a downstream semantic-model refresh task that runs only after dbt succeeds.
Verify provider arguments. Compare with native dbt scheduling; enable neither.
Explain catchup, @once history and remote-job behavior after an Airflow timeout.
```

**Success:** justify the scheduler choice and dependency behavior. Leave everything stopped/paused; a live extension requires approval and the core cleanup checks.

[Back to the workshop](README.md)
