

# General / Environment
variable "environment" {
  description = "Target environment (dev, stage, prod)"
  type        = string
  validation {
    condition     = contains(["dev","stage","prod"], var.environment)
    error_message = "Environment must be one of: dev, stage, prod"
  }
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "myproject"
}

variable "Owner" {
  description = "Owner of the resources"
  type        = string
  default     = "Team-Infrastructure"
}

variable "ManagedBy" {
  description = "Resource managed by"
  type        = string
  default     = "Terraform"
}


variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "eastus"
}

# VNet / Networking
variable "vnet_address_space" {
  description = "Address space for the VNet"
  type        = list(string)
}

variable "subnets" {
  description = "List of subnets with name and address prefix"
  type = list(object({
    name           = string
    address_prefix = string
  }))
}



variable "direction" {
  description = "Direction of network traffic (Inbound or Outbound)"
  type        = string
  default     = "Inbound"
  validation {
    condition     = contains(["Inbound","Outbound"], var.direction)
    error_message = "Direction must be Inbound or Outbound"
  }
}

variable "access" {
  description = "Allow or Deny traffic"
  type        = string
  default     = "Allow"
  validation {
    condition     = contains(["Allow","Deny"], var.access)
    error_message = "Access must be Allow or Deny"
  }
}

variable "protocol" {
  description = "Network protocol (TCP, UDP, or *)"
  type        = string

}

variable "source_port_range" {
  description = "Source port or range for network rule"
  type        = string
  
}



variable "source_address_prefix" {
  description = "Source CIDR or IP range"
  type        = string
  
}

variable "destination_address_prefix" {
  description = "Destination CIDR or IP range"
  type        = string
  
}

# Variables for ports and NSG
variable "allowed_ports" {
  type    = list(number)
}

# VM / Compute
variable "vm_size" {
  description = "Size of the virtual machine"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Administrator username for the VM"
  type        = string
  default     = "azureuser"
}


variable "publisher" {
  description = "Image publisher"
  type        = string
  default     = "Canonical"
}

variable "offer" {
  description = "Image offer"
  type        = string
  default     = "0001-com-ubuntu-server-focal"
}

variable "sku" {
  description = "Image SKU"
  type        = string
  default     = "20_04-lts"
}

variable "image_version" {
  description = "Image version (latest recommended)"
  type        = string
  default     = "latest"
}

variable "caching" {
  description = "OS disk caching type"
  type        = string
  default     = "ReadWrite"
}

variable "storage_account_type" {
  description = "OS disk storage type"
  type        = string
  default     = "Standard_LRS"
}

# Key Vault
variable "enabled_for_disk_encryption" {
  description = "Enable disk encryption for Key Vault"
  type        = bool
  default     = false
}

variable "purge_protection_enabled" {
  description = "Enable purge protection for Key Vault"
  type        = bool
  default     = false
}

variable "soft_delete_retention_days" {
  description = "Soft delete retention in days"
  type        = number
  default     = 90
}

variable "enable_rbac_authorization" {
  description = "Use RBAC for Key Vault"
  type        = bool
  default     = false
}

variable "sku_name" {
  description = "Key Vault SKU"
  type        = string
  default     = "standard"
}

variable "os_disk_size_gb" {
  description = "Specifies the size of the OS disk in GB."
  type        = number
  default     = 30  # optional default, can override per environment
  validation {
    condition     = var.os_disk_size_gb >= 30 && var.os_disk_size_gb <= 1024
    error_message = "OS disk size must be between 30 and 1024 GB."
  }
}



# Subscription
variable "subscription_id" {
  description = "Target Azure subscription ID"
  type        = string
}

variable "init_script" {
  description = "Relative path to the initialization shell script to run on VM startup"
  type        = string
  default     = "../scripts/install_services.sh"
}
