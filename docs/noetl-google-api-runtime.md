# NoETL Google API Runtime

Status: design target for local-mode infrastructure playbooks

This repository should not depend on `gcloud` command execution for normal
provisioning. The preferred direction is:

```text
NoETL playbook -> provider operation spec -> NoETL provider tool -> Google APIs
```

The provider tool can be implemented with the official Google Cloud Rust SDK
where service coverage is available, and with raw Google REST APIs where an SDK
crate is not yet practical.

## Why Move Away From `gcloud`

- A playbook should be deterministic and inspectable without relying on local
  CLI formatting.
- Local mode should work the same way on a laptop, CI runner, or controlled
  automation host.
- API calls can expose idempotency, request bodies, retry policy, and audit
  fields directly.
- A provider tool gives NoETL one place to handle auth, dry-run, policy checks,
  logging, retries, and cloud-specific differences.

## Current Playbook Contract

The playbooks now emit public-safe operation specs instead of running `gcloud`.
Each operation has this shape:

```json
{
  "provider": "google",
  "service": "cloudresourcemanager.googleapis.com",
  "method": "GET",
  "resource": "folders",
  "parent": "organizations/561323743912",
  "intent": "list folders under organization"
}
```

For mutating operations, the spec names the API endpoint and body shape but does
not include secrets, OAuth files, service-account keys, or billing account IDs.
Those values must come from runtime inputs or environment-specific secret
stores.

## Proposed NoETL Tool Shape

Future playbooks should be able to call a provider tool directly:

```yaml
tool:
  kind: provider
  provider: google
  runtime: rust-sdk
  action: google.cloudresourcemanager.folders.create
  dry_run: "{{ workload.action != 'apply' }}"
  input:
    parent: "organizations/{{ workload.org_id }}"
    display_name: "20-media"
```

Until that tool exists, the current playbooks keep local mode safe by printing
the operation specs for `plan`, `status`, and `apply`.

## Rust SDK Direction

Google announced an official Rust SDK for Google Cloud on September 9, 2025.
The Rust overview states that the SDK supports Cloud Storage, Vertex AI, Secret
Manager, and 150+ other services. The `googleapis/google-cloud-rust` repository
describes the libraries as idiomatic Rust clients and currently requires Rust
1.88 or newer.

References:

- <https://cloud.google.com/blog/topics/developers-practitioners/now-available-rust-sdk-for-google-cloud/>
- <https://docs.cloud.google.com/rust/overview>
- <https://github.com/googleapis/google-cloud-rust>

## Provider Tool Responsibilities

The NoETL provider tool should:

- accept a typed operation spec from a playbook step
- resolve Application Default Credentials or explicitly supplied credentials
  outside Git
- enforce `plan` versus `apply`
- support idempotent creates and IAM policy patching
- return normalized JSON results to the playbook
- avoid logging tokens, credential file contents, billing account IDs, or OAuth
  client secrets
- support provider families over time:
  - `google` via official Google Cloud Rust SDK and Google REST APIs
  - `aws` via AWS SDK for Rust
  - `azure` via Azure SDK for Rust or generated REST clients

## First GCP Operations To Implement

| Capability | Google API |
| --- | --- |
| List/create folders | Cloud Resource Manager v3 `folders` |
| Organization IAM | Cloud Resource Manager v1/v3 IAM policy methods |
| Project create/describe | Cloud Resource Manager v3 `projects` |
| Move project to folder | Cloud Resource Manager v3 project parent update |
| Link billing | Cloud Billing API |
| Billing account IAM | Cloud Billing API IAM policy methods |
| Enable/list services | Service Usage API |

## Local-Mode Safety

Default action remains `help` or `plan`. `apply` is allowed to emit API specs,
but actual mutation should remain blocked until the NoETL provider tool exists
and the operator deliberately enables it.
