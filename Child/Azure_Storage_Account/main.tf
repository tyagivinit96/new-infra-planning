resource "azurerm_storage_account" "stg_account_name" {
  for_each = var.stg_account_names
  name                     = each.value.name
  resource_group_name      = each.value.sonu
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type

}

output "stg_account_names" {
  value = {
    for name, s in azurerm_storage_account.stg_account_name : name => s.id
  }
}

variable "stg_account_names" {
  type = map(object({
    name = string
    location = string
    sonu = string
    account_tier = string
    account_replication_type = string
  }))
}