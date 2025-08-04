variable "location" {
  description = "Azure location for resources"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "container_app_name" {
  description = "Name of the container app"
  type        = string
}

variable "acr_login_server" {
  description = "ACR login server"
  type        = string
}

variable "acr_username" {
  description = "ACR admin username"
  type        = string
}

variable "acr_password" {
  description = "ACR admin password"
  type        = string
}

variable "image_name" {
  description = "Image name and tag"
  type        = string
}

variable "container_app_password" {
  description = "Container app pasword"
  type        = string
}
