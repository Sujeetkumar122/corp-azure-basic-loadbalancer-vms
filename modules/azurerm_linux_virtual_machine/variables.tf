variable "virtual_machines" {
  description = "Map of backend Linux Virtual Machines"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    size                = string
    admin_username      = string
    admin_password      = string
    subnet_id           = string
    backend_pool_id     = string
    tags                = optional(map(string), {})
  }))
}
