variable "resource_group_name" {
  description = "Name of the Azure resource group for the AKS infrastructure."
  type        = string
}

variable "location" {
  description = "Azure region for the resource group."
  type        = string
}

variable "tags" {
  description = "Tags to apply to the resource group."
  type        = map(string)
  default     = {}
}

variable "environment" {
  description = "Deployment environment."
  type        = string

  validation {
    condition     = contains(["dev", "stg", "prd"], var.environment)
    error_message = "environment must be dev, stg or prd."
  }
}

variable "project" {
  description = "Short project name used in resource names."
  type        = string
  default     = "aksdemo"
}

variable "vnet_address_space" {
  description = "Address space of the virtual network."
  type        = list(string)
}

variable "aks_subnet_prefix" {
  description = "CIDR of the AKS node subnet."
  type        = string
}

variable "endpoints_subnet_prefix" {
  description = "CIDR of the private endpoints subnet."
  type        = string
}

variable "log_retention_days" {
  description = "Log retention in days."
  type        = number
  default     = 30
}

variable "acr_sku" {
  description = "SKU of the container registry."
  type        = string
  default     = "Basic"
}
