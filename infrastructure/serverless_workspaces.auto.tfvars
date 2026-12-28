# Serverless-only Databricks-on-AWS workspaces to create -- one map entry each. Add a new
# workspace by adding an entry here (name/region/tier -- none of this is secret), open a PR,
# merge. Terraform auto-loads this file locally and in CI: no TF_VAR_, no `gh variable set`,
# no workflow YAML edit needed for a new serverless workspace.
#
# compute_mode = SERVERLESS (see modules/serverless_workspace) means no cross-account IAM
# role, root S3 bucket, or VPC gets created in AWS for these -- Databricks manages default
# storage and runs all compute in its own compute plane.
serverless_workspaces = {
  "org-bu1-us-east-1-dev" = {
    workspace_name = "org-bu1-us-east-1-dev"
    aws_region     = "us-east-1"
    pricing_tier   = "PREMIUM"
    admin_emails   = ["datagaiinc@gmail.com"]
    # CI service principal (github-actions-databricks-terraform), dev environment.
    admin_service_principals = ["4fb6bc25-87b8-4036-93cd-a2ce16f591ba"]
    # Standard-datasets CI (github-actions-databricks-standard-datasets-bundle): USER only.
    user_service_principals = ["02e3db1a-00b1-470b-9b78-3c203950cf8f"]
  }
  "org-bu2-us-east-1-dev" = {
    workspace_name = "org-bu2-us-east-1-dev"
    aws_region     = "us-east-1"
    pricing_tier   = "PREMIUM"
    admin_emails   = ["datagaiinc@gmail.com"]
    # CI service principal (github-actions-databricks-terraform), dev environment.
    admin_service_principals = ["4fb6bc25-87b8-4036-93cd-a2ce16f591ba"]
  }
}
