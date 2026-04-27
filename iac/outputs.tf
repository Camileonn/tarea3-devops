output "static_web_app_url" {
  value       = azurerm_static_web_app.static_web_app.default_host_name
  description = "URL de la Static Web App"
}

output "app_service_url" {
  value       = azurerm_linux_web_app.app_service.default_hostname
  description = "URL del App Service"
}
