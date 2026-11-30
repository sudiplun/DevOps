# Contributing to the DevOps Handbook

This repo is a shared team reference. Keep it clean, documented, and safe.

## Before you contribute

1. Clone the repo and install the pre-push hook:
   ```bash
   ln -sf ../../.githooks/pre-push .git/hooks/pre-push
   chmod +x .git/hooks/pre-push
   ```
2. Create a feature branch off `main`:
   ```bash
   git checkout -b feature/<your-change>
   ```

## Where to put things

| Domain | Directory |
|--------|-----------|
| Ansible playbooks/roles/inventories | `ansible/` |
| Docker Compose apps & Dockerfiles | `docker/` |
| Shell scripts | `automation/scripts/` |
| Terraform (AWS/Azure/modules) | `terraform/` |
| Kubernetes manifests | `kubernetes/` |
| Jenkins pipelines | `jenkins/pipelines/` |
| Interview questions | `docs/interview/` |
| Operational notes | `docs/notes/` |
| Cheat sheets | `docs/quick_lookup.md` |

Each code module should include a `README.md` explaining what it does, prerequisites, and how to run it.

## Formatting & lint (enforced at push)

The pre-push hook runs, when tools are installed:
- `terraform fmt -check` + `tflint`
- `yamllint`
- `hadolint`
- `shellcheck`
- `ansible-lint`

Run them locally before pushing to catch issues early.

## Secrets & state

Never commit:
- `terraform.tfstate`, `terraform.tfstate.backup`
- real `terraform.tfvars` (use `terraform.tfvars.example`)
- real `.env` (use `.env.example` / `.env.sample`)
- `.terraform/`, credentials, private keys

## Pull request checklist

- [ ] Branch created off `main`
- [ ] Pre-push hook passes (`git push` without `--no-verify`)
- [ ] New modules include a `README.md`
- [ ] No secrets or state files committed
- [ ] At least one teammate has reviewed

## Commit message convention

Use conventional commits scoped to the domain:

```
type(scope): short description

optional body
```

Types: `feat`, `fix`, `docs`, `refactor`, `chore`, `test`  
Scopes: `terraform`, `ansible`, `docker`, `kubernetes`, `jenkins`, `automation`, `docs`

Examples:
- `feat(terraform): add azure aks networking module`
- `fix(ansible): correct zabbix inventory path`
- `docs(kubernetes): add nginx ingress example`

## License

Internal team handbook.
