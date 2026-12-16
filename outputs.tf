output "mssql_database_extended_auditing_policies_id" {
  description = "Map of id values across all mssql_database_extended_auditing_policies, keyed the same as var.mssql_database_extended_auditing_policies except keys with no id are omitted"
  value       = { for k, v in azurerm_mssql_database_extended_auditing_policy.mssql_database_extended_auditing_policies : k => v.id if v.id != null && length(v.id) > 0 }
}
output "mssql_database_extended_auditing_policies_blob_storage_endpoint" {
  description = "Map of blob_storage_endpoint values across all mssql_database_extended_auditing_policies, keyed the same as var.mssql_database_extended_auditing_policies except keys with no blob_storage_endpoint are omitted"
  value       = { for k, v in azurerm_mssql_database_extended_auditing_policy.mssql_database_extended_auditing_policies : k => v.blob_storage_endpoint if v.blob_storage_endpoint != null && length(v.blob_storage_endpoint) > 0 }
}
output "mssql_database_extended_auditing_policies_database_id" {
  description = "Map of database_id values across all mssql_database_extended_auditing_policies, keyed the same as var.mssql_database_extended_auditing_policies except keys with no database_id are omitted"
  value       = { for k, v in azurerm_mssql_database_extended_auditing_policy.mssql_database_extended_auditing_policies : k => v.database_id if v.database_id != null && length(v.database_id) > 0 }
}
output "mssql_database_extended_auditing_policies_enabled" {
  description = "Map of enabled values across all mssql_database_extended_auditing_policies, keyed the same as var.mssql_database_extended_auditing_policies except keys with no enabled are omitted"
  value       = { for k, v in azurerm_mssql_database_extended_auditing_policy.mssql_database_extended_auditing_policies : k => v.enabled if v.enabled != null }
}
output "mssql_database_extended_auditing_policies_log_monitoring_enabled" {
  description = "Map of log_monitoring_enabled values across all mssql_database_extended_auditing_policies, keyed the same as var.mssql_database_extended_auditing_policies except keys with no log_monitoring_enabled are omitted"
  value       = { for k, v in azurerm_mssql_database_extended_auditing_policy.mssql_database_extended_auditing_policies : k => v.log_monitoring_enabled if v.log_monitoring_enabled != null }
}
output "mssql_database_extended_auditing_policies_retention_in_days" {
  description = "Map of retention_in_days values across all mssql_database_extended_auditing_policies, keyed the same as var.mssql_database_extended_auditing_policies except keys with no retention_in_days are omitted"
  value       = { for k, v in azurerm_mssql_database_extended_auditing_policy.mssql_database_extended_auditing_policies : k => v.retention_in_days if v.retention_in_days != null }
}
output "mssql_database_extended_auditing_policies_storage_account_access_key" {
  description = "Map of storage_account_access_key values across all mssql_database_extended_auditing_policies, keyed the same as var.mssql_database_extended_auditing_policies except keys with no storage_account_access_key are omitted"
  value       = { for k, v in azurerm_mssql_database_extended_auditing_policy.mssql_database_extended_auditing_policies : k => v.storage_account_access_key if v.storage_account_access_key != null && length(v.storage_account_access_key) > 0 }
  sensitive   = true
}
output "mssql_database_extended_auditing_policies_storage_account_access_key_is_secondary" {
  description = "Map of storage_account_access_key_is_secondary values across all mssql_database_extended_auditing_policies, keyed the same as var.mssql_database_extended_auditing_policies except keys with no storage_account_access_key_is_secondary are omitted"
  value       = { for k, v in azurerm_mssql_database_extended_auditing_policy.mssql_database_extended_auditing_policies : k => v.storage_account_access_key_is_secondary if v.storage_account_access_key_is_secondary != null }
}

