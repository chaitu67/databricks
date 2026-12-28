# Account-level Databricks groups to create -- one map entry each. Add a new group by
# adding an entry here (name/members -- none of this is secret), open a PR, merge.
# Terraform auto-loads this file locally and in CI: no TF_VAR_, no `gh variable set`,
# no workflow YAML edit needed for a new group.
#
# environment = "prod" entries have their key pattern-enforced
# (acl_<env>_<domain>[_<subdomain>]_<role>) -- see docs/naming-conventions.md. Dev
# entries aren't pattern-enforced, but follow the same convention voluntarily.
groups = {
  # dev_sales catalog (standard datasets pilot). Grants in catalog_access.auto.tfvars.
  acl_dev_sales_reader = {
    environment = "dev"
  }
  acl_dev_sales_writer = {
    environment = "dev"
    # Standard-datasets CI (github-actions-databricks-standard-datasets-bundle): deploys and runs
    # the sales loader job, which reads the landing volume and writes standard tables.
    member_service_principals = ["02e3db1a-00b1-470b-9b78-3c203950cf8f"]
  }
  acl_dev_sales_owner = {
    environment   = "dev"
    member_emails = ["datagaiinc@gmail.com"]
  }
}
