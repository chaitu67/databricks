# One-time import: bu1's CI service principal ADMIN assignment was granted automatically
# when CI created the workspace, outside Terraform. Remove this file in a follow-up PR
# once the import has been applied.
import {
  to = module.serverless_workspace["org-bu1-us-east-1-dev"].databricks_mws_permission_assignment.admin_service_principals["4fb6bc25-87b8-4036-93cd-a2ce16f591ba"]
  id = "7474645320014879|73597030018688"
}
