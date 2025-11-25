variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "vpc_id" {
  description = "VPC ID where the runner will be created"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where the runner will be created"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.xlarge" # 4 vCPU, 16 GB RAM - good for Docker builds
}

variable "github_token" {
  description = "GitHub Personal Access Token for runner registration"
  type        = string
  sensitive   = true
}

variable "github_repo" {
  description = "GitHub repository (owner/repo format)"
  type        = string
}

variable "ssh_private_key_path" {
  description = "Path to SSH private key for Ansible provisioning"
  type        = string
  default     = "~/.ssh/id_rsa"
}
