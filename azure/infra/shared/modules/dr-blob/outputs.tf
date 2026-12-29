output "storage" {
  value = {
    account_name = azurerm_storage_account.dr.name
    containers = {
      for name, container in azurerm_storage_container.dr : name => {
        id  = container.id
        url = container.url
      }
    }
  }
}
