variable "mssql_database_extended_auditing_policies" {
  description = <<EOT
Map of mssql_database_extended_auditing_policies, attributes below
Required:
    - database_id
Optional:
    - blob_storage_endpoint
    - enabled
    - log_monitoring_enabled
    - retention_in_days
    - storage_account_access_key
    - storage_account_access_key_key_vault_id (with storage_account_access_key_key_vault_secret_name, reads storage_account_access_key from Key Vault instead)
    - storage_account_access_key_key_vault_secret_name (with storage_account_access_key_key_vault_id, reads storage_account_access_key from Key Vault instead)
    - storage_account_access_key_is_secondary
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    database_id                                      = string
    blob_storage_endpoint                            = optional(string)
    enabled                                          = optional(bool)
    log_monitoring_enabled                           = optional(bool)
    retention_in_days                                = optional(number)
    storage_account_access_key                       = optional(string)
    storage_account_access_key_key_vault_id          = optional(string)
    storage_account_access_key_key_vault_secret_name = optional(string)
    storage_account_access_key_is_secondary          = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_database_extended_auditing_policies : (
        (v.storage_account_access_key_key_vault_id == null) == (v.storage_account_access_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both storage_account_access_key_key_vault_id and storage_account_access_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_database_extended_auditing_policies : (
        can(regex("^(/[^/]+/[^/]+)+$", v.database_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_database_extended_auditing_policies : (
        v.storage_account_access_key == null || (length(v.storage_account_access_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_database_extended_auditing_policies : (
        v.retention_in_days == null || (v.retention_in_days >= 0 && v.retention_in_days <= 3285)
      )
    ])
    error_message = "must be between 0 and 3285"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

