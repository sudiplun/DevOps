# DevOps Team Handbook

This repo is the team's shared DevOps reference library. It contains hands-on, ready-to-run examples for the tools we operate in production: **Terraform, Ansible, Docker, Kubernetes, Jenkins, and shell automation**, plus interview prep and operational notes.

It is intentionally a **library, not a single application** — each folder is an independent module you can copy, adapt, and run.

---

## Repository layout

```
DevOps/
├── .githooks/               # pre-push hook source (formatting + linting)
├── ansible/                 # Ansible playbooks, roles, inventories
│   ├── playbooks/<domain>/  # e.g. docker, lamp, xrdp, zabbix, base-packages
│   ├── inventories/         # shared inventory templates
│   └── roles/               # reusable Ansible roles
├── automation/              # standalone shell scripts
│   └── scripts/
├── docker/                  # Compose projects & Dockerfiles
│   ├── apps/<service>/      # homelab, php-db, python-app, webserver-app
│   └── monitoring/          # zabbix, ...
├── docs/                    # team reference (non-executable)
│   ├── interview/           # mock questions & topics
│   ├── notes/               # operational runbooks & notes
│   └── quick_lookup.md      # cheat-sheet
├── jenkins/                 # CI/CD pipelines & job images
│   ├── pipelines/
│   └── images/
├── kubernetes/              # K8s manifests (was "Kubenetes")
│   └── nginx/
├── nodejs/                  # tiny Node.js demo app
├── terraform/               # Infrastructure as Code
│   ├── aws/ec2/             # AWS EC2 instance
│   ├── azure/aks/           # AKS cluster + modules
│   ├── azure/multiple-vm/
│   ├── azure/practice/
│   └── modules/             # shared Terraform modules
├── .gitignore               # never commit state, secrets, or .env
├── CONTRIBUTING.md          # how to contribute to this handbook
├── README.md                # this file
└── .githooks/pre-push       # formatting/lint gate (see below)
```

> **Note:** `terraform.tfstate`, `*.tfvars`, `.env`, `.terraform/`, and IDE/OS files are gitignored and must never be committed. Use the `*.example` / `*.sample` files as templates.

---

## Pre-push hook (formatting + lint)

A `pre-push` hook runs formatting and linting automatically before every `git push`. If a check fails, the push is blocked.

**Install once (per clone):**

```bash
# From the repo root:
ln -sf ../../.githooks/pre-push .git/hooks/pre-push
chmod +x .git/hooks/pre-push
```

**What it checks** (only runs when the tool is installed):

| Tool | What it validates |
|------|-------------------|
| `terraform fmt -check` | Terraform formatting |
| `tflint` | Terraform lint |
| `yamllint` | Ansible / Compose / Kubernetes YAML |
| `hadolint` | Dockerfile best practices |
| `shellcheck` | Shell scripts |
| `ansible-lint` | Ansible playbooks |

**Skip (emergency only):** `git push --no-verify`

---

## Quick start by domain

### Terraform
```bash
cd terraform/aws/ec2          # or azure/aks, azure/multiple-vm, ...
cp terraform.tfvars.example terraform.tfvars   # edit with your values
terraform init
terraform fmt                 # format before committing
terraform plan
terraform apply               # only when reviewed
```
Never commit `terraform.tfstate` or real `terraform.tfvars`.

### Ansible
```bash
cd ansible/playbooks/<domain>
ansible-playbook -i inventory.ini playbook.yaml
```

### Docker
```bash
cd docker/apps/<service>
docker compose up -d          # or docker-compose
```

### Kubernetes
```bash
cd kubernetes/nginx
kubectl apply -f nginx-deployment.yml
kubectl apply -f ingress.yml
```

### Jenkins
See `jenkins/pipelines/README.md` for local + Docker + Azure pipeline examples.

### Shell automation
```bash
chmod +x automation/scripts/*.sh
./automation/scripts/remove-gvfs-autostart.sh
```

---

## Contributing

This is a team handbook — improvements are welcome.

1. Create a branch: `git checkout -b feature/<description>`
2. Make your change in the appropriate domain folder.
3. Add/update a `README.md` if you add a new module.
4. Run the pre-push checks manually before pushing:
   ```bash
   terraform fmt -check   # in terraform modules
   yamllint ansible docker kubernetes jenkins
   shellcheck automation/scripts/*.sh
   hadolint docker/**/Dockerfile
   ansible-lint ansible
   ```
5. Push: `git push` (the hook will verify).
6. Open a pull request; a teammate must review before merge.

**Commit message convention:** `type(scope): short description`  
e.g. `feat(terraform): add azure aks networking module`, `fix(ansible): correct zabbix inventory path`

---

## Secrets & state policy

- ✅ Do commit: `.tf`, `.tfvars.example`, `*.example`, `*.sample`, playbooks, Dockerfiles, scripts, docs.
- ❌ Never commit: `terraform.tfstate*`, `terraform.tfvars` (real values), `.env` (real values), credentials, private keys, provider cache (`.terraform/`).
- Use `*.example` / `*.sample` files to document required variables without leaking values.

---

## License

Internal team handbook. Free to use and adapt within the organization.
