terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.50"
    }
  }
}

provider "azurerm" {
  features {}
}

module "resource_group" {
  source   = "./modules/resource_group"
  name     = var.resource_group_name
  location = var.location
}

module "acr" {
  source                  = "./modules/acr"
  resource_group_name     = module.resource_group.name
  location                = var.location
  acr_name                = var.acr_name
}

module "container_app" {
  source                  = "./modules/container_app"
  location                = var.location
  resource_group_name     = module.resource_group.name
  container_app_name      = var.container_app_name
  acr_login_server        = module.acr.login_server
  acr_username            = module.acr.username
  acr_password            = module.acr.password
  image_name              = var.image_name
  container_app_password  = var.container_app_password
}
