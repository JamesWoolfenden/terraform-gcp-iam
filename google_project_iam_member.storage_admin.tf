# Replaces the authoritative google_project_iam_binding.storage_admin (formerly storageadmin).
# The removed blocks forget the old binding instead of destroying it, so existing grants
# survive the migration.
removed {
  from = google_project_iam_binding.storage_admin

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_project_iam_binding.storageadmin

  lifecycle {
    destroy = false
  }
}

# holden:ignore:HLD_GCP_204: storage.admin is the intended scope for this grant — module callers control membership via var.storageadmins
resource "google_project_iam_member" "storage_admin" {
  for_each = var.storageadmins

  project = var.project
  role    = "roles/storage.admin"
  member  = each.value
}
