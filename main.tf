resource "azurerm_resource_management_private_link" "resource_management_private_links" {
  for_each = var.resource_management_private_links

  location            = each.value.location
  name                = each.value.name
  resource_group_name = each.value.resource_group_name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

