# One-time adoption of resources that exist but were created outside Terraform. Each block is a
# no-op once applied; remove it in a follow-up PR after the import has landed.
#
# org-bu2-us-east-1-dev: serverless workspace created by hand in the account console on
# 2026-09-13, after org-bu1-us-east-1-dev landed via PR #21. Its live settings match the
# serverless_workspaces.auto.tfvars entry exactly, so the import changes nothing.
import {
  to = module.serverless_workspace["org-bu2-us-east-1-dev"].databricks_mws_workspaces.this
  id = "2c51201c-6fce-46c8-9807-2ae29c4187c3/7474660600484499"
}

# Its existing ADMIN assignment for the account user in admin_emails (principal 72074737255140).
import {
  to = module.serverless_workspace["org-bu2-us-east-1-dev"].databricks_mws_permission_assignment.admins["datagaiinc@gmail.com"]
  id = "7474660600484499|72074737255140"
}
