resource "azurerm_container_registry" "acr" {
  name                = var.acrname
  resource_group_name = var.rgname
  location            = var.location
  sku                 = "Basic"
  admin_enabled       = true
}
resource "azurerm_service_plan" "asp" {
  name                = var.appserviceplan
  location            = var.location
  resource_group_name = var.rgname
  sku_name            = var.appserviceplansku
  os_type             = var.appserviceplan-ostype
}

resource "azurerm_linux_web_app" "webapp" {
  name                = var.webapp-name
  location            = azurerm_service_plan.asp.location
  resource_group_name = azurerm_service_plan.asp.resource_group_name
  service_plan_id     = azurerm_service_plan.asp.id

  site_config {
    always_on = true
    app_command_line = "python main.py"

    application_stack {
      docker_image_name        = "${var.docker_image_name}:${var.docker_image_tag}"
      docker_registry_url      = "https://${azurerm_container_registry.acr.login_server}"
      docker_registry_username = azurerm_container_registry.acr.admin_username
      docker_registry_password = azurerm_container_registry.acr.admin_password
    }
  }

  app_settings = {
    WEBSITES_ENABLE_APP_SERVICE_STORAGE = "false"
    "SCM_DO_BUILD_DURING_DEPLOYMENT"      = "true"
  }
}
/*
resource "azurerm_monitor_autoscale_setting" "autoscale" {
  name                = var.autoscale-name
  location            = azurerm_service_plan.asp.location
  resource_group_name = azurerm_service_plan.asp.resource_group_name
  target_resource_id  = azurerm_service_plan.asp.id
  profile {
    name = "defaultProfile"
    capacity {
      default = 1
      minimum = 1
      maximum = 2
    }
    rule {
      metric_trigger {
        metric_name        = "CPUPercentage"
        metric_resource_id = azurerm_service_plan.asp.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT5M"
        time_aggregation   = "Average"
        operator           = "GreaterThan"
        threshold          = 5
      }
      scale_action {
        direction = "Increase"
        type      = "ChangeCount"
        value     = "1"
        cooldown  = "PT1M"
      }
    }
    rule {
      metric_trigger {
        metric_name        = "CPUPercentage"
        metric_resource_id = azurerm_service_plan.asp.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT5M"
        time_aggregation   = "Average"
        operator           = "LessThan"
        threshold          = 80
      }
      scale_action {
        direction = "Decrease"
        type      = "ChangeCount"
        value     = "1"
        cooldown  = "PT1M"
      }
    }
  }
  notification {
    email {
      send_to_subscription_administrator    = false
      send_to_subscription_co_administrator = false
      custom_emails                         = [var.notificationemail]
    }
  }
}
*/