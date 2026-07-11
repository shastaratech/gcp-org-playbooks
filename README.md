# ShastaraTech GCP Org Playbooks

NoETL local-mode playbooks for managing Google Cloud resources under the
ShastaraTech organization.

Organization:

```text
ORG_ID=561323743912
```

These playbooks are intentionally dry-run first. Use `--set action=plan` to see
what will happen, then `--set action=apply` when you are ready.

## Repo Scope

- Create and inspect organization folders.
- Grant organization-level IAM so admins do not need per-project grants.
- Grant billing IAM without committing the billing account ID.
- Create/move/link projects.
- Enable APIs for purpose-specific projects.
- Bootstrap the YouTube publisher project used by `bio-memory-rust-lab`.

## Safety Rules

- Do not commit billing account IDs.
- Do not commit personal OAuth files, tokens, or service-account keys.
- Prefer Google Groups over direct user grants for long-term IAM.
- Run `action=plan` before `action=apply`.
- Keep production projects separate from sandbox and experiments.

## Prerequisites

```bash
gcloud auth login
gcloud auth application-default login
gcloud config set account <admin-account>
noetl --version
```

Recommended NoETL version is `>= 2.8.7`; older local-mode builds may still run
simple shell playbooks but might not support every current routing feature.

## Folder Layout

Recommended folders:

```text
shastaratech-org
├── 00-shared
├── 10-platform
├── 20-media
├── 30-websites
└── 90-sandbox
```

## Quick Start

Plan folder creation:

```bash
noetl run automation/gcp_org/org_folders.yaml --runtime local \
  --set action=plan \
  --set org_id=561323743912
```

Apply folder creation:

```bash
noetl run automation/gcp_org/org_folders.yaml --runtime local \
  --set action=apply \
  --set org_id=561323743912
```

Grant org admin roles to direct users during bootstrap:

```bash
noetl run automation/gcp_org/org_iam.yaml --runtime local \
  --set action=apply \
  --set org_id=561323743912 \
  --set admin_users="admin1@example.com,admin2@example.com"
```

For long-term use, replace direct users with a Google Group:

```bash
noetl run automation/gcp_org/org_iam.yaml --runtime local \
  --set action=apply \
  --set org_id=561323743912 \
  --set admin_groups="gcp-org-admins@shastaratech.example"
```

Bootstrap the YouTube publisher project:

```bash
noetl run automation/gcp_org/youtube_publisher_project.yaml --runtime local \
  --set action=plan \
  --set org_id=561323743912 \
  --set billing_account_id="$SHASTARATECH_BILLING_ACCOUNT_ID"
```

## Playbooks

| Playbook | Purpose |
| --- | --- |
| `automation/gcp_org/org_folders.yaml` | Create/list standard org folders. |
| `automation/gcp_org/org_iam.yaml` | Grant org-level admin roles to users/groups. |
| `automation/gcp_org/billing_iam.yaml` | Grant billing account IAM to users/groups. |
| `automation/gcp_org/project_factory.yaml` | Create/move/link projects and enable APIs. |
| `automation/gcp_org/youtube_publisher_project.yaml` | Create/configure the YouTube publisher project. |
| `automation/gcp_org/bootstrap_foundation.yaml` | Print the recommended bootstrap sequence. |

## Related Repos

- NoETL meta repo: `/Users/akuksin/projects/noetl/ai-meta`
- NoETL ops playbooks: `/Users/akuksin/projects/noetl/ai-meta/repos/ops`
- YouTube course repo: `/Users/akuksin/projects/shastaratech/bio-memory-rust-lab`
