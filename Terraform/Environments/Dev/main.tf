module "resgrp" {
  source   = "../../Modules/Resource Group"
  rgname   = var.rgname
  location = var.location
}
module "compute" {
  source                = "../../Modules/Compute"
  location              = module.resgrp.rglocation
  rgname                = module.resgrp.rgname
  appserviceplan        = var.appserviceplan
  appserviceplan-ostype = var.appserviceplan-ostype
  appserviceplansku     = var.appserviceplansku
  webapp-name           = var.webapp-name
  autoscale-name        = var.autoscale-name
  notificationemail     = data.azurerm_key_vault_secret.akvs.value
  acrname               = var.acrname
  docker_image_name     = var.docker_image_name
  docker_image_tag      = var.docker_image_tag
}