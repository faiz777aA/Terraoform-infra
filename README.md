# Terraform Azure Learning

This repository is a hands-on path for learning Terraform by building Azure infrastructure. The first lab creates an empty Azure resource group. The next lab adds a small Ubuntu VM and the network resources needed to connect to it.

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

## Lab 2: Create an Ubuntu VM

The VM uses SSH public-key authentication. Its network security group permits SSH only from the public IP/CIDR you provide; do not open port 22 to `0.0.0.0/0`.

1. Generate a dedicated SSH key in PowerShell:

   ```powershell
   New-Item -ItemType Directory -Force "$env:USERPROFILE\.ssh" | Out-Null
   ssh-keygen -t ed25519 -f "$env:USERPROFILE\.ssh\terraform_azure" -C "terraform-learning"
   ```

   Keep the private key (`terraform_azure`) on your computer. Terraform reads only the public key (`terraform_azure.pub`).

2. Create your local, ignored variable file and edit it:

   ```powershell
   Copy-Item terraform.tfvars.example terraform.tfvars
   notepad terraform.tfvars
   ```

   Replace the example `admin_source_cidr` with your current public IPv4 address followed by `/32`. `terraform.tfvars` is ignored by Git and should not be committed.

3. Sign in to Azure if you have not already, set the subscription ID in this PowerShell session, then initialize and review:

   ```powershell
   az login
   $env:ARM_SUBSCRIPTION_ID = (az account show --query id -o tsv)
   terraform init
   terraform fmt
   terraform validate
   terraform plan
   ```

   Check the plan carefully. It creates a VM, managed OS disk, virtual network, network security group, network interface, and public IP. These resources can incur charges.

4. Create the resources only after reviewing the plan:

   ```powershell
   terraform apply
   ```

5. Connect to the VM and destroy the lab when finished:

   ```powershell
   $publicIp = terraform output -raw vm_public_ip
   ssh -i "$env:USERPROFILE\.ssh\terraform_azure" "azureuser@$publicIp"
   terraform destroy
   ```

Destroying the resources stops their ongoing charges. Do not commit `terraform.tfstate`, `terraform.tfvars`, or your private SSH key.

## What to learn in this lab

- `main.tf`: Terraform and Azure provider configuration, plus the resource declaration
- `variables.tf`: reusable inputs such as the resource group name and location
- `outputs.tf`: values Terraform reports after applying
- `init`, `fmt`, `validate`, `plan`, `apply`, and `destroy`
- Terraform state: `terraform.tfstate` maps configuration to real Azure resources. Keep it private and do not commit it.

Next, we can learn Terraform modules, remote state, and GitHub Actions.
