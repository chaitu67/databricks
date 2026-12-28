# Unity Catalog privilege grants -- one map entry per catalog-or-schema securable. Add a
# new grant by adding an entry here (or a new `grants` list item to an existing entry),
# open a PR, merge. Terraform auto-loads this file locally and in CI: no TF_VAR_, no
# `gh variable set`, no workflow YAML edit needed for a new grant.
#
# Catalog-level (schema = null) grants cascade to every current and future schema, table
# and volume in the catalog. databricks_grants is authoritative: it owns ALL grants on its
# securable, so add privileges here, never in the UI.
catalog_grants = {
  # dev_sales: standard datasets pilot. Schemas stay Terraform-owned (no CREATE_SCHEMA);
  # READ_VOLUME / WRITE_VOLUME cover the landing volume (landing.files).
  dev_sales = {
    catalog = "dev_sales"
    grants = [
      {
        group      = "acl_dev_sales_reader"
        privileges = ["USE_CATALOG", "USE_SCHEMA", "SELECT", "READ_VOLUME"]
      },
      {
        group      = "acl_dev_sales_writer"
        privileges = ["USE_CATALOG", "USE_SCHEMA", "SELECT", "READ_VOLUME", "MODIFY", "CREATE_TABLE", "WRITE_VOLUME"]
      },
      {
        group      = "acl_dev_sales_owner"
        privileges = ["ALL_PRIVILEGES"]
      },
    ]
  }
}
