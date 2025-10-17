environment = "prod"
subscription_id = ""
vnet_address_space      = ["10.0.0.0/16"]
subnets = [
  { name = "subnet1", address_prefix = "10.0.1.0/24" },
  { name = "subnet2", address_prefix = "10.0.2.0/24" }
]
vm_size                = "Standard_B2s"
location               = "EastUS"
admin_username         = "azureuser"
publisher              = "Canonical"
offer                  = "0001-com-ubuntu-server-focal"
sku                    = "20_04-lts"
image_version          = "latest"
caching                = "ReadWrite"
storage_account_type   = "Standard_LRS"
direction                   = "Inbound"
access                      = "Allow"
protocol                    = "Tcp"
source_port_range           = "*"
source_address_prefix       = "*"
destination_address_prefix  = "*"
enabled_for_disk_encryption = "true"
purge_protection_enabled    = "false"
soft_delete_retention_days  = "7"
enable_rbac_authorization   = "true"
sku_name                    = "premium"
project_name                = "myproject"
Owner                       = "DevOps Team"
ManagedBy                   = "Terraform"
os_disk_size_gb             = 64
allowed_ports               = [22, 80]