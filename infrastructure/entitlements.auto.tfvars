# Workspace entitlements for service principals -- one entry each, keyed by application ID
# (a client ID, not a secret). Add an entry here, open a PR, merge. Applies to the workspace the
# default databricks provider targets (org-bu1-us-east-1-dev).
service_principal_entitlements = {
  # Standard-datasets CI (github-actions-databricks-standard-datasets-bundle): bundle deploys.
  "02e3db1a-00b1-470b-9b78-3c203950cf8f" = {
    workspace_access = true
  }
}
