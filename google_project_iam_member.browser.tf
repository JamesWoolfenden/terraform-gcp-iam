# Replaces the authoritative google_project_iam_binding.browser. The removed block forgets
# the old binding instead of destroying it, so existing grants survive the migration.
removed {
  from = google_project_iam_binding.browser

  lifecycle {
    destroy = false
  }
}

resource "google_project_iam_member" "browser" {
  for_each = var.browsers

  project = var.project
  role    = "roles/browser"
  member  = each.value
}
