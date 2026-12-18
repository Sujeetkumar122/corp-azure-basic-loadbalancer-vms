environment       = "dev"
location          = "eastus2"
vm_admin_username = "azureuser"
vm_admin_password = "P@ssw0rdBasicLBDev2026!"

common_tags = {
  Environment = "dev"
  ManagedBy   = "Terraform"
  Project     = "Basic-LoadBalancer-VMs"
}

resource_groups = {
  "web" = {
    name     = "rg-dev-basic-lb-eastus2-01"
    location = "eastus2"
  }
}

vnets = {
  "lb-vnet" = {
    name                = "vnet-dev-basic-lb-01"
    location            = "eastus2"
    resource_group_name = "rg-dev-basic-lb-eastus2-01"
    address_space       = ["10.50.0.0/16"]
  }
}

subnets = {
  "backend" = {
    name                = "snet-dev-backend-01"
    vnet_key            = "lb-vnet"
    resource_group_name = "rg-dev-basic-lb-eastus2-01"
    prefix              = "10.50.1.0/24"
  }
}

backend_vms = {
  "vm-01" = {
    name = "vm-dev-lb-node-01"
    size = "Standard_B2s"
  }
  "vm-02" = {
    name = "vm-dev-lb-node-02"
    size = "Standard_B2s"
  }
}
