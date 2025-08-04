resource "azurerm_container_app_environment" "container_app_env" {
  name                = "${var.container_app_name}-env"
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_container_app" "container_app_1" {
  name                         = var.container_app_name
  container_app_environment_id = azurerm_container_app_environment.env.id
  resource_group_name          = var.resource_group_name
  location                     = var.location
  revision_mode                = "Single"

    template {
    min_replicas = 1
    max_replicas = 1

    container {
      name   = "keycloak"
      image  = "node:3.22.1-alpine"
      cpu    = 0.25
      memory = "0.5Gi"

      env {
        name  = "user"
        value = "admin"
      }

      env {
        name  = "password"
        value = var.container_app_password
      }
    }
  }

  registry {
    server   = var.acr_login_server
    username = var.acr_username
  }

  ingress {
    external_enabled = true
    target_port      = 3000
    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }
}
