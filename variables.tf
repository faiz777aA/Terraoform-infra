variable "resource_group_name" {
  description = "Name of the resource group for Terraform practice."
  type        = string
  default     = "rg-terraform-learning"
}

variable "location" {
  description = "Azure region for the resource group."
  type        = string
  default     = "eastus"
}
