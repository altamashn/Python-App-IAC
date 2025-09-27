variable "rgname" {
  type        = string
  description = "Name of the resource group"
}
variable "location" {
  type        = string
  description = "Location of resource group"
}
variable "acrname" {
  type        = string
  description = "Name of Azure container registry"
}
variable "appserviceplan" {
  type        = string
  description = "Name of App service plan"
}
variable "appserviceplansku" {
  type        = string
  description = "SKU of app service plan"
}
variable "appserviceplan-ostype" {
  type        = string
  description = "OS type of app service plan"
}
variable "webapp-name" {
  type        = string
  description = "Name of azure web app"
}
variable "autoscale-name" {
  type        = string
  description = "Name of Autoscale setting"
}
variable "notificationemail" {
  type = string
}
variable "docker_image_name" {
  type        = string
  description = "Docker image name inside ACR"
}

variable "docker_image_tag" {
  type        = string
  description = "Docker image tag"
  default     = "latest"
}