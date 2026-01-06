resource "azurerm_subnet" "subnet_name" {
  for_each             = var.subnets
  name                 = each.value.name
  resource_group_name  = each.value.sonu
  virtual_network_name = each.value.vnets
  address_prefixes     = each.value.address_prefixes
}


variable "subnets" {
  type = map(object({
    name             = string
    vnets         = string
    sonu             = string
    address_prefixes = list(string)
  }))
}

output "subnets" {
  value = {
    for name, s in azurerm_subnet.subnet_name : name  => s.id
  }
}

