{{ config(materialized='view', tags=['smoke']) }}

-- Smoke test: no upstream tables required. Confirms dbt + Trino + VAST catalog wiring.
select
    1 as ok,
    current_timestamp as checked_at,
    '{{ this.schema }}' as dbt_schema,
    '{{ this.database }}' as dbt_catalog
