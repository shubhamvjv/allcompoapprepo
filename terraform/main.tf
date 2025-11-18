terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  # Add backend if needed (optional)
  # backend "azurerm" {}
}

provider "azurerm" {
  features {}
}

# ---------------------------
# Resource Group
# ---------------------------
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    environment = "production"
  }
}

# ---------------------------
# App Service Plan
# ---------------------------
resource "azurerm_service_plan" "app_plan" {
  name                = var.app_service_plan_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  os_type  = "Linux"
  sku_name = "B1" # or S1 for prod

  tags = {
    environment = "production"
  }
}

# ---------------------------
# Linux Web App
# ---------------------------
resource "azurerm_linux_web_app" "web_app" {
  name                = var.app_service_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_service_plan.app_plan.location
  service_plan_id     = azurerm_service_plan.app_plan.id

  https_only = true

  identity {
    type = "SystemAssigned"
  }

  site_config {
    always_on = true

    application_stack {
      node_version = "20-lts"
    }

    # Required for Next.js standalone deployments
    startup_command = "node server.js"
  }

  app_settings = {
    NODE_ENV                    = "production"
    WEBSITES_PORT               = "3000"            # For Next.js server.js
    WEBSITE_RUN_FROM_PACKAGE    = "1"               # For ZIP deploy (GitHub Actions)
  }

  tags = {
    environment = "production"
  }
}
