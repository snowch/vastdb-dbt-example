# dbt + VAST (Trino) — minimal example

VAST is queried through **Trino** using the `vast` catalog. dbt talks to Trino via **[dbt-trino](https://github.com/starburstdata/dbt-trino)**. This matches the layout used in [snowch/vastdata_siem_demo / services/dbt](https://github.com/snowch/vastdata_siem_demo/tree/66047e5417237c7363fda37c8d32140616b9f2c2/services/dbt): `type: trino`, `catalog: vast`, and a schema of the form `bucket|namespace`.

## Quickstart

1. Create a virtualenv and install dbt:

   ```bash
   python3 -m venv .venv
   source .venv/bin/activate
   pip install -r requirements.txt
   ```

2. Copy environment template and set **your** Trino host and VAST schema (`bucket|namespace`):

   ```bash
   cp .env.example .env
   # edit .env
   set -a && source .env && set +a
   ```

3. Point dbt at the local `profiles/` directory (or merge `profiles/profiles.yml` into `~/.dbt/profiles.yml`):

   ```bash
   export DBT_PROFILES_DIR="$PWD/profiles"
   ```

4. Verify compile, then run the smoke model (creates a view in the target schema):

   ```bash
   dbt parse
   dbt debug   # optional: needs a reachable Trino + VAST catalog
   dbt run --select example_connection_check
   ```

## Project layout

| Item | Purpose |
|------|---------|
| `profiles/profiles.yml` | Trino/VAST profile (`vast_trino`) |
| `models/example/example_connection_check.sql` | Single view; no source tables required |

For LDAP or password auth, add the appropriate `method` and `password` fields to the `dev` output in `profiles/profiles.yml` per the [Trino dbt setup guide](https://docs.getdbt.com/docs/local/connect-data-platform/trino-setup).
