module "rg" {
  source   = "../../modules/rg"
  rg_name  = "dev-rg"
  location = "West US 2"

}

module "acr" {
  depends_on    = [module.rg]
  source        = "../../modules/acr"
  acr_name      = "devacr12345"
  location      = "West US 2"
  rg_name       = "dev-rg"
  admin_enabled = true

}

module "sqlserver1" {
  depends_on     = [module.rg]
  source         = "../../modules/sqlserver"
  rg_name        = "dev-rg"
  location       = "West US 2"
  server_name    = "devsqlserver12345"
  admin_login    = "sqladminuser"
  admin_password = "P@ssw0rd1234!"
}

module "sqldb" {
  depends_on        = [module.sqlserver1]
  source            = "../../modules/sqldatabase"
  db_name           = "devsqldbansh"
  rg_name           = "dev-rg"
  location          = "West US 2"
  server_name       = "devsqlserver12345"
  service_objective = "S0"
  server_id         = module.sqlserver1.server_id

}

# output "server_id" {
#   value = azurerm_mssql_server.sqlserver1.id
# }


module "aks_cluster" {
  depends_on = [module.rg]
  source     = "../../modules/aks"
  aks_name   = "akscluster12345"
  location   = "West US 2"
  rg_name    = "dev-rg"
  dns_prefix = "devaksdns"
}

module "stg1" {
  depends_on = [module.rg]
  source     = "../../modules/stg"
  stg_name   = "devstgansh12345"
  location   = "West US 2"
  rg_name    = "dev-rg"
}

# module "key vault" {
#     source       = "../../modules/key vault"
#     kv_name      = "devkeyvault12345"
#     location     = module.rg.location
#     rg_name      = module.rg.rg_name    
#     tenant_id = 

# }

# module "mi" {
#   source   = "../../modules/managedidentity"
#   mi_name  = "dev-mi"
#   location = "East US"
#   rg_name  = "dev-rg"
# }
