output "lb_public_ips" {
  description = "Public IP addresses of Load Balancers"
  value       = { for k, v in azurerm_public_ip.pip : k => v.ip_address }
}

output "backend_pool_ids" {
  description = "Backend Address Pool IDs"
  value       = { for k, v in azurerm_lb_backend_address_pool.pool : k => v.id }
}
