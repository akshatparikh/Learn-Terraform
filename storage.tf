resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

resource "azurerm_storage_account" "site" {
  name                     = "sttflab${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
}

resource "azurerm_storage_account_static_website" "site" {
  storage_account_id = azurerm_storage_account.site.id
  index_document     = "index.html"
  error_404_document = "index.html"
}

resource "azurerm_storage_blob" "index" {
  name                 = "index.html"
  source               = "${path.module}/index.html"
  type                 = "Block"
  storage_container_id = "${azurerm_storage_account.site.id}/blobServices/default/containers/$web"
  content_type         = "text/html"

  depends_on = [azurerm_storage_account_static_website.site]
}

# resource "azurerm_storage_blob" "error" {
#   name                 = "404.html"
#   source               = "public/404.html"
#   type                 = "Block"
#   storage_container_id = "${azurerm_storage_account.site.id}/blobServices/default/containers/$web"
#   content_type         = "text/html"
# }
