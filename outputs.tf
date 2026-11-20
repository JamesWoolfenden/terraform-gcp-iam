output "service_account_email" {
  value       = google_service_account.service_account_users.email
  description = "Email of the service account that roles/iam.serviceAccountUser is scoped to"
}

output "service_account_name" {
  value       = google_service_account.service_account_users.name
  description = "Fully qualified name (projects/{project}/serviceAccounts/{email}) of the service account"
}

output "service_account_unique_id" {
  value       = google_service_account.service_account_users.unique_id
  description = "Numeric unique ID of the service account"
}

output "break_glass_private_key" {
  value       = try(google_service_account_key.break_glass[0].private_key, null)
  description = "Base64 encoded private key of the break-glass service account key, null when var.enable_break_glass_access is false"
  sensitive   = true
}
