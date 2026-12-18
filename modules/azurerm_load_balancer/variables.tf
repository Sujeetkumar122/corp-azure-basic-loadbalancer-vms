variable "load_balancers" {
  description = "Map of Azure Standard Public Load Balancers"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    frontend_port       = optional(number, 80)
    backend_port        = optional(number, 80)
    tags                = optional(map(string), {})
  }))
}
