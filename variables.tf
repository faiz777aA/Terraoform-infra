variable "resource_group_name" {
  description = "Name of the resource group for Terraform practice."
  type        = string
  default     = "rg-terraform-learning"
}

variable "location" {
  description = "Azure region for the resource group."
  type        = string
  default     = "centralindia"
}

variable "vm_name" {
  description = "Name of the Linux virtual machine."
  type        = string
  default     = "vm-terraform-learning"
}

variable "vm_size" {
  description = "Azure VM size. B1s is a small, low-cost learning size."
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Linux administrator username."
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key used to access the VM."
  type        = string
  default     = "~/.ssh/terraform_azure.pub"
}

variable "admin_source_cidr" {
  description = "Your public IPv4 address in CIDR notation, for example 198.51.100.10/32."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.admin_source_cidr))
    error_message = "admin_source_cidr must be a valid IPv4 CIDR, preferably your public IP with /32."
  }
}
