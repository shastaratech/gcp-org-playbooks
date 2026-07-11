#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

noetl run automation/gcp_org/bootstrap_foundation.yaml --runtime local --set action=plan
noetl run automation/gcp_org/org_folders.yaml --runtime local --set action=help --set org_id=561323743912
noetl run automation/gcp_org/org_iam.yaml --runtime local --set action=plan --set admin_groups=gcp-org-admins@example.com
noetl run automation/gcp_org/billing_iam.yaml --runtime local --set action=plan --set billing_account_id=example-billing-account --set admin_groups=gcp-billing-admins@example.com
noetl run automation/gcp_org/project_factory.yaml --runtime local --set action=plan --set folder_name=20-media --set project_id=example-project --set display_name="Example Project" --set apis=serviceusage.googleapis.com
noetl run automation/gcp_org/youtube_publisher_project.yaml --runtime local --set action=plan

echo "Validation dry-runs completed"
