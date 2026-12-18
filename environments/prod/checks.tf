check "environment_name_validation" {
  assert {
    condition     = var.environment == "prod"
    error_message = "Production environment must be set to prod."
  }
}

check "backend_vm_count" {
  assert {
    condition     = length(var.backend_vms) >= 2
    error_message = "At least 2 backend VMs must be configured for load balancing."
  }
}
