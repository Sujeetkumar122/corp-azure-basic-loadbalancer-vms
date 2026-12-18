resource "azurerm_public_ip" "pip" {
  for_each = var.load_balancers

  name                = "pip-${each.value.name}"
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = each.value.tags
}

resource "azurerm_lb" "lb" {
  for_each = var.load_balancers

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                 = "PublicFrontendIP"
    public_ip_address_id = azurerm_public_ip.pip[each.key].id
  }

  tags = each.value.tags
}

resource "azurerm_lb_backend_address_pool" "pool" {
  for_each = var.load_balancers

  loadbalancer_id = azurerm_lb.lb[each.key].id
  name            = "BackendPool-${each.value.name}"
}

resource "azurerm_lb_probe" "probe" {
  for_each = var.load_balancers

  loadbalancer_id = azurerm_lb.lb[each.key].id
  name            = "http-probe"
  port            = each.value.backend_port
}

resource "azurerm_lb_rule" "rule" {
  for_each = var.load_balancers

  loadbalancer_id                = azurerm_lb.lb[each.key].id
  name                           = "http-rule"
  protocol                       = "Tcp"
  frontend_port                  = each.value.frontend_port
  backend_port                   = each.value.backend_port
  frontend_ip_configuration_name = "PublicFrontendIP"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.pool[each.key].id]
  probe_id                       = azurerm_lb_probe.probe[each.key].id
}
