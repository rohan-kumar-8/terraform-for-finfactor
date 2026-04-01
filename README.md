# FinFactor Azure Infrastructure

This repository contains Terraform scripts for managing Azure infrastructure for FinFactor.

## Prerequisites

*   [Terraform](https://developer.hashicorp.com/terraform/downloads) installed (v4.x provider compatible)
*   Azure Subscription access

## Directory Structure

*   `modules/`: Reusable Terraform modules.
*   `Dev/`: Configuration for the Development environment.
*   `Prod/`: Configuration for the Production environment.

## How to Run

Follow these steps to deploy or modify infrastructure:

1.  **Navigate to the environment folder:**
    Open a PowerShell terminal and change into the desired environment directory (e.g., `Dev`).
    ```powershell
    cd Dev
    ```

2.  **Set Authentication Environment Variables:**
    Execute the helper script to authenticate Terraform with Azure using the Service Principal credentials.
    ```powershell
    .\set_auth_env.ps1
    ```

3.  **Initialize Terraform:**
    Initialize the workspace to download providers and modules.
    ```powershell
    terraform init
    ```

4.  **Preview Changes (Plan):**
    Run a plan to see what changes Terraform will attempt to make.
    ```powershell
    terraform plan
    ```

5.  **Apply Changes:**
    Apply the configuration to create/update resources.
    ```powershell
    terraform apply
    ```

## How to Add Resources

This project follows a **data-driven** approach. Most resources are defined in `*.auto.tfvars` files, while `main.tf` contains the logic to iterate over them.

There are two ways to add resources:

### Scenario A: Adding Another Instance of an Existing Resource
(e.g., Adding a new Virtual Machine, Storage Account, or Database)

This is the most common scenario. You usually **do not** need to touch `main.tf` or `variables.tf`.

1.  **Identify the Resource Type:**
    Determine which resource you want to add (e.g., Virtual Machine).
2.  **Locate the Configuration File:**
    Look for the corresponding `*.auto.tfvars` file in your environment folder (e.g., `Prod/DC` or `Prod/DR`).
    *   **VMs:** `virtual_machines.auto.tfvars` (or `compute.auto.tfvars`)
    *   **Networking:** `networking.auto.tfvars`
    *   **Databases:** `mysql_servers.auto.tfvars` (or `mysql.auto.tfvars`)
    *   **Monitoring:** `monitor_*.auto.tfvars`
    *   **Others:** Look for the specific file (e.g., `aks.auto.tfvars`, `storage.auto.tfvars`).
3.  **Add Configuration Block:**
    Copy an existing block within the map variable loop and paste it as a new entry.
    *   **Unique Key:** Ensure the map key (e.g., `"vm-web-02"`) is unique within that block.
    *   **Update Values:** Update the parameters (name, IP, size, etc.) for the new resource.
    
    **Example (Adding a Storage Account):**
    ```hcl
    storage_accounts = {
      "existing_account" = { ... }
      
      # NEW ENTRY
      "new_storage_account" = {
        name                     = "stfinfactornew01"
        resource_group_name      = "rg-prod-data-01"
        location                 = "southindia"
        account_tier             = "Standard"
        account_replication_type = "LRS"
        tags                     = { Environment = "Prod" }
      }
    }
    ```
4.  **Verify:**
    Run `terraform plan` to ensure Terraform detects **one element to add**.

### Scenario B: Adding a Completely New Resource Type
(e.g., Adding a resource not yet referenced in `main.tf`)

If the resource type (e.g., Azure Redis Cache) is not yet defined in `main.tf`, follow these steps:

1.  **Update `main.tf`:**
    Add a new `module` block in `main.tf`. Use `for_each` to iterate over a map variable.
    ```hcl
    module "redis_cache" {
      source   = "../../modules/azurerm_redis_cache"
      for_each = var.redis_caches
      # ... pass variables ...
    }
    ```
2.  **Update `variables.tf`:**
    Define the input variable that the module will iterate over.
    ```hcl
    variable "redis_caches" {
      description = "Map of Redis Cache configurations"
      type = map(object({
        name = string
        # ... other fields ...
      }))
      default = {}
    }
    ```
3.  **Create/Update `*.auto.tfvars`:**
    Create a new file (e.g., `redis.auto.tfvars`) or add to an existing relevant file. Define the specific resources here.
    ```hcl
    redis_caches = {
      "redis1" = {
        name = "my-redis-cache"
        # ...
      }
    }
    ```
4.  **Verify:**
    Execute `terraform init` (to download the new module) and then `terraform plan`.
