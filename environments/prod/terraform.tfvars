environment       = "prod"
location          = "eastus2"
vm_admin_username = "azureuser"
vm_admin_password = "P@ssw0rdBasicLBProd2026!"

common_tags = {
  Environment = "prod"
  ManagedBy   = "Terraform"
  Project     = "Basic-LoadBalancer-VMs"
}

resource_groups = {
  "web" = {
    name     = "rg-prod-basic-lb-eastus2-01"
    location = "eastus2"
  }
}

vnets = {
  "lb-vnet" = {
    name                = "vnet-prod-basic-lb-01"
    location            = "eastus2"
    resource_group_name = "rg-prod-basic-lb-eastus2-01"
    address_space       = ["10.60.0.0/16"]
  }
}

subnets = {
  "backend" = {
    name                = "snet-prod-backend-01"
    vnet_key            = "lb-vnet"
    resource_group_name = "rg-prod-basic-lb-eastus2-01"
    prefix              = "10.60.1.0/24"
  }
}

backend_vms = {
  "vm-01" = {
    name = "vm-prod-lb-node-01"
    size = "Standard_D2s_v5"
  }
  "vm-02" = {
    name = "vm-prod-lb-node-02"
    size = "Standard_D2s_v5"
  }
}
