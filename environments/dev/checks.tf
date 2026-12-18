check "environment_name_validation" {
  assert {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Variable 'environment' must be dev, stage, or prod."
  }
}

check "backend_vm_count" {
  assert {
    condition     = length(var.backend_vms) >= 2
    error_message = "At least 2 backend VMs must be configured for load balancing."
  }
}
