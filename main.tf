module "storage_account" {
  source = "git::https://github.com/AMeesCorp-Modules/terraform-azure-sa.git?ref=v5.0.0"

  storage = {
    name                              = var.storage.name
    resource_group_name               = var.storage.resource_group_name
    location                          = var.storage.location
    shared_access_key_enabled         = false
    default_to_oauth_authentication   = true
    public_network_access             = "Disabled"
    min_tls_version                   = "TLS1_2"
    local_user_enabled                = false
    provisioned_billing_model_version = var.storage.provisioned_billing_model_version

    network_rules = {
      bypass         = ["None"]
      default_action = "Deny"
    }
  }
}

#  module "private_endpoint" {
#    source = "git::https://github.com/AMeesCorp-Modules/terraform-azure-pe.git?ref=v3.1.0"
#  }

#  module "rbac" {
#    source = "git::https://github.com/AMeesCorp-Modules/terraform-azure-rbac.git"
#  }
  
