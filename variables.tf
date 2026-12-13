variable "resource_group_name" {
  type    = string
  default = "rg-identity-zerotrust-prod"
}

variable "location" {
  type    = string
  default = "eastus2"
}

variable "key_vault_name" {
  type    = string
  default = "kv-zerotrust-prod-001"
}
