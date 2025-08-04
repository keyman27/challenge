output "login_server" {
  value = azurerm_container_registry.this.login_server
}

output "username" {
  value = azurerm_container_registry.this.admin_username
}

output "password" {
  value = azurerm_container_registry.this.admin_password
}
