module "base" {
  source = "../modules/1_base"

  location    = var.location
  name        = var.project
  alert_email = var.alert_email
}

module "storage" {
  source = "../modules/2_storage"

  name                = var.project
  suffix              = var.storage_prefix
  location            = var.location
  resource_group_name = module.base.resource_group_name
}

module "security" {
  source = "../modules/3_security"

  name                = var.project
  suffix              = var.security_prefix
  location            = var.location
  resource_group_name = module.base.resource_group_name
  tenant_id           = module.base.tenant_id
  client_id           = module.base.client_id
  object_id           = module.base.object_id
}

module "containers" {
  source = "../modules/4_containers"

  location            = var.location
  resource_group_name = module.base.resource_group_name
}

module "ml_workspace" {
  source = "../modules/5_ml-workspace"

  location            = var.location
  resource_group_name = module.base.resource_group_name
}

module "qdrant" {
  source = "../modules/6_qdrant"
}

module "monitoring" {
  source = "../modules/7_monitoring"

  location            = var.location
  resource_group_name = module.base.resource_group_name
}
