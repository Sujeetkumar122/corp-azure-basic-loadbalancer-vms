module "resource_groups" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "virtual_networks" {
  source     = "../../modules/azurerm_virtual_network"
  vnets      = var.vnets
  subnets    = var.subnets
  depends_on = [module.resource_groups]
}

module "load_balancer" {
  source = "../../modules/azurerm_load_balancer"
  load_balancers = {
    "web-lb" = {
      name                = "lb-${var.environment}-basic-web-01"
      location            = var.location
      resource_group_name = module.resource_groups.resource_group_names["web"]
      frontend_port       = 80
      backend_port        = 80
      tags                = var.common_tags
    }
  }
  depends_on = [module.resource_groups]
}

module "virtual_machines" {
  source = "../../modules/azurerm_linux_virtual_machine"
  virtual_machines = {
    for k, v in var.backend_vms : k => {
      name                = v.name
      location            = var.location
      resource_group_name = module.resource_groups.resource_group_names["web"]
      size                = v.size
      admin_username      = var.vm_admin_username
      admin_password      = var.vm_admin_password
      subnet_id           = module.virtual_networks.subnet_ids["backend"]
      backend_pool_id     = module.load_balancer.backend_pool_ids["web-lb"]
      tags                = var.common_tags
    }
  }
  depends_on = [module.virtual_networks, module.load_balancer]
}
