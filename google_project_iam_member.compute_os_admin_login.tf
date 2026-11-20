# Replaces the authoritative google_project_iam_binding.compute_os_admin_login. The removed block forgets
# the old binding instead of destroying it, so existing grants survive the migration.
removed {
  from = google_project_iam_binding.compute_os_admin_login

  lifecycle {
    destroy = false
  }
}

resource "google_project_iam_member" "compute_os_admin_login" {
  for_each = var.osadminlogins

  project = var.project
  role    = "roles/compute.osAdminLogin"
  member  = each.value

  dynamic "condition" {
    for_each = var.osadminlogin_condition == null ? [] : [var.osadminlogin_condition]
    content {
      title       = condition.value.title
      description = condition.value.description
      expression  = condition.value.expression
    }
  }
}
