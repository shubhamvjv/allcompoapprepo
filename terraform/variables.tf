variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "location" {
  description = "The Azure region to deploy resources."
  type        = string
}

variable "app_service_plan_name" {
  description = "The Azure App Service Plan name."
  type        = string
}

variable "app_service_name" {
  description = "The globally unique Azure Web App name."
  type        = string
}
