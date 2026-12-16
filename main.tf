module "storage_account" {
  source = "git::https://github.com/AMeesCorp-Modules/terraform-azure-sa.git?ref=v5.1.0"

  resource_group_name = var.resource_group_name
  location            = var.location

  storage = merge(var.storage, {
    account_replication_type        = "GRS"
    shared_access_key_enabled       = false
    default_to_oauth_authentication = true
    public_network_access           = "Disabled"
    min_tls_version                 = "TLS1_2"
    https_traffic_only_enabled      = true
    network_rules = merge(
      var.storage.network_rules,
      {
        bypass         = ["None"]
        default_action = "Deny"
      }
    )
  })
}

module "private_endpoint" {
  source = "git::https://github.com/AMeesCorp-Modules/terraform-azure-pe.git?ref=v3.1.0"

  resource_group_name = var.resource_group_name
  location            = var.location

  endpoints = var.endpoints
}

module "rbac" {
  source = "git::https://github.com/AMeesCorp-Modules/terraform-azure-rbac.git?ref=v4.0.0"

  role_assignments = var.role_assignments
}  
