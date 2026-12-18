# Corporate Azure Basic Load Balancer & Linux VMs Foundation

## Overview
Foundational modular Terraform repository provisioning an **Azure Standard Public Load Balancer** (with Backend Address Pool, HTTP Health Probe, and Load Balancing Rules) distributing traffic across multiple **Linux Virtual Machines**.

## Directory Structure
Zero loose `.tf` files in root.
```text
corp-azure-basic-loadbalancer-vms/
├── .gitignore
├── .tflint.hcl
├── README.md
├── environments/
│   ├── dev/
│   └── prod/
└── modules/
    ├── azurerm_resource_group/
    ├── azurerm_virtual_network/
    ├── azurerm_load_balancer/
    └── azurerm_linux_virtual_machine/
```

## Quick Start
```bash
cd environments/dev
terraform init
terraform plan -out=dev.tfplan
terraform apply dev.tfplan
```
