resource "azurerm_virtual_network" "vnet_name" {
  for_each = var.vnets
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.sonu
  address_space       = each.value.address_space
  dns_servers         = each.value.dns_servers
}

variable "vnets" {
  type = map(object({
    name = string
    location = string
    sonu = string
    address_space = list(string)
    dns_servers = list(string)
  }))
}
