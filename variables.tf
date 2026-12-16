variable "storage" {
  description = "Contains all storage configurations"
  type = object({
    name                              = string
    resource_group_name               = string
    location                          = string
    provisioned_billing_model_version = string
  })
}
