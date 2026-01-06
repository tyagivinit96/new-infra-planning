resource "azurerm_public_ip" "pip_name" {
  for_each = var.pips
  name                = each.value.name
  resource_group_name = each.value.sonu
  location            = each.value.location
  allocation_method   = each.value.allocation_method

  tags = {
    environment = "Production"
  }
}

output "pips" {
  value = {
    for name, p in azurerm_public_ip.pip_name : name => p.id 
  }
}

variable "pips" {
  type = map(object({
    name     = string
    location = string
    sonu     = string
    allocation_method = string
  }))
}
