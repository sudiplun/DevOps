# AWS EC2 instance (Terraform)

Provisions a single EC2 instance with:

- **2 vCPU / 2 GiB RAM** — `t3.small` (default, configurable via `instance_type`)
- **20 GiB root disk** — encrypted `gp3` EBS volume
- Ubuntu-independent base image: latest **Amazon Linux 2023** (override with `ami_id`)
- Security group with SSH (port 22) and optional HTTP (port 80)
- Public IP in the region's **default VPC** (a default VPC must exist)

## Usage

```bash
cd iac
cp terraform.tfvars.example terraform.tfvars   # edit values
terraform init
terraform plan
terraform apply
```

Connect:

```bash
terraform output -raw instance_public_ip
ssh ec2-user@<public-ip>
```

Tear down:

```bash
terraform destroy
```

## Notes

- Set `key_name` to an existing EC2 key pair to enable SSH.
- Restrict `ssh_cidr` to your own IP (`x.x.x.x/32`) instead of `0.0.0.0/0`.
- Terraform state is local and git-ignored. For shared use, configure a remote
  backend (S3 + DynamoDB lock) in `versions.tf`.
- `t3.small` is burstable; for sustained CPU use `t3a.small` or `m7i.large`.
