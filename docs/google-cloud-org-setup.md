# Google Cloud Organization Setup

This repo manages resources under:

```text
ORG_ID=561323743912
```

## Bootstrap Identity

Use the account that currently has organization administration privileges for
`shastaratech-org`.

The playbooks no longer require `gcloud` command execution. They emit Google API
operation specs that a NoETL provider tool can execute once implemented. For
now, run `action=plan` to inspect intended API calls and keep `apply` gated.

## Recommended Admin Model

Short term:

- Grant direct user access with `org_iam.yaml`.

Long term:

- Create Google Groups such as:
  - `gcp-org-admins@...`
  - `gcp-billing-admins@...`
  - `gcp-platform-admins@...`
- Grant IAM roles to groups.
- Manage people in Google Workspace or Cloud Identity.

## Why Folders

IAM roles granted on folders are inherited by projects under those folders.
Folders give ShastaraTech one place to separate shared infrastructure, NoETL,
media/publishing, websites, and sandbox experiments.

## Why Separate Projects

Google APIs are enabled per project. Splitting projects isolates IAM, quotas,
OAuth clients, audit logs, and billing visibility. Use a small number of
purpose-specific projects rather than one project per tiny experiment.

## NoETL API Provider Direction

The target model is:

```text
NoETL local mode -> Google provider tool -> Google APIs
```

The provider tool should own authentication, retry policy, idempotency checks,
and mutation gates. The playbooks should keep declaring intent: folders, IAM,
billing links, projects, and services.

The companion design note is:

- [NoETL Google API Runtime](noetl-google-api-runtime.md)
