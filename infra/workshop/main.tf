module "base" {
  source = "../modules/base"

  location    = var.location
  name        = var.project
  alert_email = var.alert_email
}

module "storage" {
  source = "../modules/storage"

  location            = var.location
  resource_group_name = module.base.resource_group_name
}

module "security" {
  source = "../modules/security"

  location            = var.location
  resource_group_name = module.base.resource_group_name
}

module "monitoring" {
  source = "../modules/monitoring"

  location            = var.location
  resource_group_name = module.base.resource_group_name
}

module "containers" {
  source = "../modules/containers"

  location            = var.location
  resource_group_name = module.base.resource_group_name
}

module "ml_workspace" {
  source = "../modules/ml-workspace"

  location            = var.location
  resource_group_name = module.base.resource_group_name
}

module "qdrant" {
  source = "../modules/qdrant"
}
