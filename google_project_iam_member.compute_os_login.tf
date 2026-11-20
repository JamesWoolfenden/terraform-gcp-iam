# Replaces the authoritative google_project_iam_binding.compute_os_login. The removed block forgets
# the old binding instead of destroying it, so existing grants survive the migration.
removed {
  from = google_project_iam_binding.compute_os_login

  lifecycle {
    destroy = false
  }
}

resource "google_project_iam_member" "compute_os_login" {
  for_each = var.oslogins

  project = var.project
  role    = "roles/compute.osLogin"
  member  = each.value

  dynamic "condition" {
    for_each = var.oslogin_condition == null ? [] : [var.oslogin_condition]
    content {
      title       = condition.value.title
      description = condition.value.description
      expression  = condition.value.expression
    }
  }
}
