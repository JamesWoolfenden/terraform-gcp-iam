# Replaces the authoritative google_project_iam_binding.viewer. The removed block forgets
# the old binding instead of destroying it, so existing grants survive the migration.
removed {
  from = google_project_iam_binding.viewer

  lifecycle {
    destroy = false
  }
}

resource "google_project_iam_member" "viewer" {
  # checkov:skip=CKV_GCP_117: viewer
  # holden:ignore:HLD_GCP_044 — roles/viewer is intentional here
  for_each = var.viewers

  project = var.project
  role    = "roles/viewer"
  member  = each.value
}
