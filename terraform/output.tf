output "web_app_default_hostname" {
  description = "Default public URL of the Web App."
  value       = azurerm_linux_web_app.web_app.default_hostname
}

output "web_app_id" {
  description = "The Web App resource ID."
  value       = azurerm_linux_web_app.web_app.id
}

output "web_app_principal_id" {
  description = "The Managed Identity principal ID."
  value       = azurerm_linux_web_app.web_app.identity[0].principal_id
}
