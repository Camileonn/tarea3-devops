# Se crea un grupo de recursos compartido para todo el proyecto
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

# Azure Static Web App
# Se utiliza el SKU 'Free' para cumplir con los requisitos académicos sin generar costos.
resource "azurerm_static_web_app" "static_web_app" {
  name                = "stapp-tarea3-node"
  resource_group_name = azurerm_resource_group.rg.name
  location            = "centralus"
  sku_tier            = "Free"
  sku_size            = "Free"
}
