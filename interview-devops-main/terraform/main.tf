# ============================================================================
# Step 3 — Terraform: provision a server on Vultr   (YOUR TASK — no solution provided)
# ============================================================================
#
# Goal: write Terraform that CAN create a small Debian 13 server on Vultr.
#       You do NOT need to apply it — `terraform validate` is enough.
#
# What we expect:
#   - Pin the Terraform and Vultr provider versions.
#   - Configure the Vultr provider (keep the API key out of version control —
#     explain how you'd pass it).
#   - Define a small Debian 13 instance (use the smallest reasonable plan).
#   - Attach a firewall that allows inbound SSH (22) and HTTP (80).
#   - Output the server's public IP so it can be fed into Ansible (Step 4).
#
# Organize variables / outputs into separate files if you prefer.
#
# How we'll check:
#   - `terraform init` + `terraform validate` pass.
#
# TODO: write your Terraform configuration here.

#I’ve only ever used Terraform in conjunction with AWS. 
#This is my first time setting up a Vultr provider. 

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    vultr = {
      source  = "vultr/vultr"
      version = "2.31.2"
    }
  }
}

provider "vultr" {
  api_key = var.vultr_api_key
  rate_limit = 100
  retry_limit = 3
}

variable "vultr_api_key" {
  description = "Vultr API Key"
  type        = string
  sensitive   = true
}

variable "ssh_key_id" {
  description = "SSH-key в Vultr"
  type        = string
}

variable "region" {
  description = "vultr region"
  type        = string
  default     = "ams"
}

variable "server_name" {
  description = "name"
  type        = string
  default     = "step3"
}
# firewall
resource "vultr_firewall_group" "web" {
  description = "access SSH and HTTP"
}

resource "vultr_firewall_rule" "ssh" {
  firewall_group_id = vultr_firewall_group.web.id
  protocol          = "tcp"
  ip_type           = "v4"
  subnet            = "0.0.0.0"
  subnet_size       = 0
  port              = "22"
  notes             = "SSH"
}

resource "vultr_firewall_rule" "http" {
  firewall_group_id = vultr_firewall_group.web.id
  protocol          = "tcp"
  ip_type           = "v4"
  subnet            = "0.0.0.0"
  subnet_size       = 0
  port              = "80"
  notes             = "HTTP"
}
#server
resource "vultr_instance" "web" {
  label             = var.server_name
  region            = var.region
  plan              = "vc2-1c-1gb" 
  os_id             = 2625         
  ssh_key_ids       = [var.ssh_key_id]
  firewall_group_id = vultr_firewall_group.web.id
  backups           = "disabled"
}
#Ansible step4
output "server_ip" {
  description = "public IP"
  value       = vultr_instance.web.main_ip
}