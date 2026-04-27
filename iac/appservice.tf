# Plan de App Service
# Se utiliza SKU 'B1' (Basic 1) porque es el más económico que soporta Web App for Containers (Linux).
resource "azurerm_service_plan" "app_plan" {
  name                = "plan-tarea3-node"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  os_type             = "Linux"
  sku_name            = "B1"
}

# Web App para Contenedores
resource "azurerm_linux_web_app" "app_service" {
  name                = "app-tarea3-node"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan_id     = azurerm_service_plan.app_plan.id

  site_config {
    application_stack {
      # Imagen dummy inicial, será reemplazada por el pipeline en la primera ejecución
      docker_image_name = "nginx:latest"
      docker_registry_url = "https://index.docker.io/v1"
    }
  }

  app_settings = {
    "WEBSITES_PORT" = "8080" # Indica al App Service qué puerto expone el contenedor
  }
}
