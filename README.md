# Terraform Azure Learning

This repository is a hands-on path for learning Terraform by building Azure infrastructure. The first lab creates an empty Azure resource group, which gives us a safe place to learn Terraform's workflow before adding billable resources.

## Lab 1: Create a resource group

### Prerequisites

- Terraform CLI
- Azure CLI
- An Azure subscription with permission to create resource groups

### Steps (PowerShell)

1. Sign in to Azure and select the subscription you want to use:

   ```powershell
   az login
   az account show
   ```

   If you have more than one subscription, select the right one with `az account set --subscription "<subscription-id>"`.

2. Set the subscription ID for the AzureRM provider in this PowerShell session:

   ```powershell
   $env:ARM_SUBSCRIPTION_ID = (az account show --query id -o tsv)
   ```

3. From the repository directory, initialize and check the Terraform configuration:

   ```powershell
   terraform init
   terraform fmt
   terraform validate
   ```

4. Preview the changes, then create the resource group:

   ```powershell
   terraform plan
   terraform apply
   ```

   Read the plan before confirming `apply`. Terraform does not create anything until you approve the apply prompt.

5. View the output and clean up the lab when finished:

   ```powershell
   terraform output
   terraform destroy
   ```

The lab's default resource group name and location can be changed in `variables.tf`. The Azure resource group itself has no usage charge, but later labs may create billable resources.

## What to learn in this lab

- `main.tf`: Terraform and Azure provider configuration, plus the resource declaration
- `variables.tf`: reusable inputs such as the resource group name and location
- `outputs.tf`: values Terraform reports after applying
- `init`, `fmt`, `validate`, `plan`, `apply`, and `destroy`
- Terraform state: `terraform.tfstate` maps configuration to real Azure resources. Keep it private and do not commit it.

Next, we can build on this foundation with a virtual network and subnet, then learn variables, outputs, modules, and remote state.
