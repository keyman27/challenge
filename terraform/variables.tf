variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
}

variable "location" {
  description = "Azure region to deploy resources"
  type        = string
  default     = "East US"
}

variable "acr_name" {
  description = "Azure Container Registry name"
  type        = string
}

variable "container_app_name" {
  description = "Name of the Container App"
  type        = string
}

variable "image_name" {
  description = "Name of the container image"
  type        = string
}

variable "app_secret_value" {
  description = "Secret value to store in Key Vault"
  type        = string
}

variable "alert_action_group_id" {
  description = "Azure Monitor Action Group ID"
  type        = string
}

variable "container_app_password" {
  description = "Container app pasword"
  type        = string
}
