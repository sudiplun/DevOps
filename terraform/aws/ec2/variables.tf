variable "aws_region" {
  description = "AWS region to deploy the instance in"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name used to prefix resources and tag them"
  type        = string
  default     = "devops-iac"
}

variable "environment" {
  description = "Environment name (e.g. dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "EC2 instance type (t3.small = 2 vCPU / 2 GiB RAM)"
  type        = string
  default     = "t3.small"
}

variable "ami_id" {
  description = "Optional custom AMI ID. Leave empty to use the latest Amazon Linux 2023 AMI"
  type        = string
  default     = ""
}

variable "root_volume_size" {
  description = "Root EBS volume size in GiB"
  type        = number
  default     = 20
}

variable "root_volume_type" {
  description = "Root EBS volume type"
  type        = string
  default     = "gp3"
}

variable "key_name" {
  description = "Existing EC2 key pair name for SSH access. Leave empty to create the instance without a key pair"
  type        = string
  default     = ""
}

variable "ssh_cidr" {
  description = "CIDR allowed to reach the instance over SSH"
  type        = string
  default     = "0.0.0.0/0"
}

variable "allowed_http" {
  description = "Whether to allow inbound HTTP (port 80) from the internet"
  type        = bool
  default     = false
}

variable "allowed_port_3000" {
  description = "Whether to allow inbound port 3000 from the internet"
  type        = bool
  default     = false
}
