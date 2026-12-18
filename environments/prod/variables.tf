variable "environment" {
  description = "Target deployment environment"
  type        = string
  default     = "prod"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastus2"
}

variable "common_tags" {
  description = "Baseline tags"
  type        = map(string)
  default     = {}
}

variable "resource_groups" {
  description = "Map of resource groups"
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "vnets" {
  description = "Map of VNets"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string), {})
  }))
}

variable "subnets" {
  description = "Map of Subnets"
  type = map(object({
    name                = string
    vnet_key            = string
    resource_group_name = string
    prefix              = string
  }))
  default = {}
}

variable "vm_admin_username" {
  description = "VM admin username"
  type        = string
  default     = "azureuser"
}

variable "vm_admin_password" {
  description = "VM admin password"
  type        = string
  sensitive   = true
}

variable "backend_vms" {
  description = "Map of backend VMs behind Load Balancer"
  type = map(object({
    name = string
    size = string
  }))
}
