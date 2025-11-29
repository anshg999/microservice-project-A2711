resource "azurerm_managed_identity" "mi" {
  name                = var.mi_name
  location            = var.location
  resource_group_name = var.rg_name

  tags = {
    Environment = "Devlopment"
  }
}
