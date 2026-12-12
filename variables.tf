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

variable "kubernetes_version" {
  description = "Kubernetes version. null uses the AKS default."
  type        = string
  default     = null
}

variable "system_node_vm_size" {
  description = "VM size of the system node pool."
  type        = string
  default     = "Standard_D2s_v5"
}

variable "system_node_count" {
  description = "Autoscaling limits of the system pool."
  type        = object({ min = number, max = number })
}

variable "availability_zones" {
  description = "Zones used by the node pools."
  type        = list(string)
  default     = ["1", "2", "3"]
}

variable "sku_tier" {
  description = "AKS pricing tier."
  type        = string
  default     = "Free"
}

variable "user_node_vm_size" {
  description = "VM size of the user node pool."
  type        = string
  default     = "Standard_D2s_v5"
}

variable "user_node_count" {
  description = "Autoscaling limits of the user pool."
  type        = object({ min = number, max = number })
}

variable "admin_group_object_ids" {
  description = "Object IDs of the Entra groups with cluster admin access."
  type        = list(string)
  default     = []
}
