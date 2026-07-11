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

## Source References

- NoETL meta: `/Users/akuksin/projects/noetl/ai-meta`
- NoETL operational playbooks:
  `/Users/akuksin/projects/noetl/ai-meta/repos/ops`

