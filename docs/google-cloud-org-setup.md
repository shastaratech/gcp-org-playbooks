# Google Cloud Organization Setup

This repo manages resources under:

```text
ORG_ID=561323743912
```

## Bootstrap Identity

Use the account that currently has organization administration privileges for
`shastaratech-org`.

```bash
gcloud auth login
gcloud organizations describe 561323743912
```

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

