terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
}

data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "iam" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_user_assigned_identity" "workload" {
  name                = "id-workload-zerotrust-prod"
  resource_group_name = azurerm_resource_group.iam.name
  location            = azurerm_resource_group.iam.location
}

resource "azurerm_key_vault" "vault" {
  name                       = var.key_vault_name
  location                   = azurerm_resource_group.iam.location
  resource_group_name        = azurerm_resource_group.iam.name
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  enable_rbac_authorization  = true
  purge_protection_enabled   = true
  soft_delete_retention_days = 90
}

resource "azurerm_role_assignment" "kv_secrets_user" {
  scope                = azurerm_key_vault.vault.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.workload.principal_id
}
