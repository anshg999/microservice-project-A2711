resource "azurerm_mssql_server" "sqlserver1" {
  name                         = var.server_name
  resource_group_name          = var.rg_name
  location                     = var.location
  administrator_login          = var.admin_login
  administrator_login_password = var.admin_password
   minimum_tls_version          = "1.2"
   version                      = "12.0"
  


  tags = {
    Environment = "Devlopment"
  }
}

output "server_id" {
  value = azurerm_mssql_server.sqlserver1.id
}
