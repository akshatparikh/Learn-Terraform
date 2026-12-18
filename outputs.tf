output "website_url" {
  value = azurerm_storage_account.site.primary_web_endpoint
}
output "tenant_id" { value = data.azurerm_client_config.current.tenant_id }

output "subscription_name" {
  value = data.azurerm_subscription.current.display_name
}
