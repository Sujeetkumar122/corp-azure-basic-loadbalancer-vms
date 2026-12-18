output "lb_public_ip" {
  description = "Public IP of Load Balancer"
  value       = module.load_balancer.lb_public_ips["web-lb"]
}

output "vm_ids" {
  description = "IDs of backend VMs"
  value       = module.virtual_machines.vm_ids
}
