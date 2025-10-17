output "public_ip_address" {
  value = module.vm.public_ip_address
}

output "admin_password" {
  description = "The randomly generated admin password"
  value       = nonsensitive(random_password.admin_password.result)
}

