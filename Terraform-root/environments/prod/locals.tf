locals {
  project_name    = var.project_name
  environment     = var.environment
  location        = var.location
  resource_prefix = "${local.project_name}-${local.environment}"

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = var.ManagedBy
    Owner       = var.Owner
  }
}
