# ShastaraTech GCP Org Playbooks — Agent Instructions

This repository contains public operational playbooks for Google Cloud
organization management.

## Rules

- Never commit secrets, OAuth files, service-account keys, billing account IDs,
  access tokens, or personal credential exports.
- Keep destructive operations behind explicit `action=apply` or stronger action
  names.
- Default playbooks to `help` or `plan`, not mutation.
- Prefer Google Groups over direct users in examples.
- Use NoETL local mode:

```bash
noetl run <playbook.yaml> --runtime local --set action=plan
```

- Prefer Google API operation specs over `gcloud` shell commands. If a playbook
  needs a capability not yet supported by NoETL, emit a typed operation spec and
  document the required provider-tool behavior.

## Source References

- NoETL meta: `/Users/akuksin/projects/noetl/ai-meta`
- NoETL operational playbooks:
  `/Users/akuksin/projects/noetl/ai-meta/repos/ops`
