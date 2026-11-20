variable "project" {
  description = "The GCP project to run against"
  type        = string

  validation {
    condition     = length(var.project) > 0
    error_message = "project must not be empty."
  }
}

variable "browsers" {
  type        = set(string)
  description = "Members granted roles/browser"
  default     = []

  validation {
    condition     = alltrue([for m in var.browsers : can(regex("^(user|group|serviceAccount|domain|principal|principalSet):", m))])
    error_message = "Each member must be prefixed with user:, group:, serviceAccount:, domain:, principal: or principalSet:."
  }
}

variable "viewers" {
  type        = set(string)
  description = "Members granted roles/viewer"
  default     = []

  validation {
    condition     = alltrue([for m in var.viewers : can(regex("^(user|group|serviceAccount|domain|principal|principalSet):", m))])
    error_message = "Each member must be prefixed with user:, group:, serviceAccount:, domain:, principal: or principalSet:."
  }
}

variable "storageadmins" {
  type        = set(string)
  description = "Members granted roles/storage.admin"
  default     = []

  validation {
    condition     = alltrue([for m in var.storageadmins : can(regex("^(user|group|serviceAccount|principal|principalSet):", m))])
    error_message = "Each member must be prefixed with user:, group:, serviceAccount:, principal: or principalSet: (domain: is not allowed for roles/storage.admin)."
  }
}

variable "oslogins" {
  type        = set(string)
  description = "Members granted roles/compute.osLogin"
  default     = []

  validation {
    condition     = alltrue([for m in var.oslogins : can(regex("^(user|group|serviceAccount|principal|principalSet):", m))])
    error_message = "Each member must be prefixed with user:, group:, serviceAccount:, principal: or principalSet: (domain: is not allowed for roles/compute.osLogin)."
  }
}

variable "oslogin_condition" {
  type = object({
    title       = string
    description = optional(string)
    expression  = string
  })
  default     = null
  description = "Optional IAM condition scoping the roles/compute.osLogin grant, e.g. to specific instances via a CEL expression on resource.name. Leave null (default) to grant project-wide."

  validation {
    condition     = var.oslogin_condition == null || (length(var.oslogin_condition.title) > 0 && length(var.oslogin_condition.expression) > 0)
    error_message = "oslogin_condition, when set, must include a non-empty title and expression."
  }
}

variable "osadminlogins" {
  type        = set(string)
  description = "Members granted roles/compute.osAdminLogin; requires osadminlogin_condition when non-empty"
  default     = []

  validation {
    condition     = alltrue([for m in var.osadminlogins : can(regex("^(user|group|serviceAccount|principal|principalSet):", m))])
    error_message = "Each member must be prefixed with user:, group:, serviceAccount:, principal: or principalSet: (domain: is not allowed for roles/compute.osAdminLogin)."
  }
}

variable "osadminlogin_condition" {
  type = object({
    title       = string
    description = optional(string)
    expression  = string
  })
  default     = null
  description = "IAM condition scoping the roles/compute.osAdminLogin grant, e.g. to specific instances via a CEL expression on resource.name. Required whenever osadminlogins is non-empty."

  validation {
    condition     = var.osadminlogin_condition == null ? length(var.osadminlogins) == 0 : (length(var.osadminlogin_condition.title) > 0 && length(var.osadminlogin_condition.expression) > 0)
    error_message = "osadminlogin_condition is required (with a non-empty title and expression) whenever osadminlogins is non-empty: roles/compute.osAdminLogin is root-equivalent on every OS Login VM it covers."
  }
}

variable "service_account_users" {
  type        = set(string)
  description = "Members granted roles/iam.serviceAccountUser on the module's service account"

  validation {
    condition     = alltrue([for m in var.service_account_users : can(regex("^(user|group|serviceAccount|principal|principalSet):", m))])
    error_message = "Each member must be prefixed with user:, group:, serviceAccount:, principal: or principalSet: (domain: is not allowed for roles/iam.serviceAccountUser on the module's service account)."
  }
}

variable "service_account_account_id" {
  type        = string
  description = "account_id (the local part of the email, e.g. \"ci-runner\") for the service account that roles/iam.serviceAccountUser is scoped to"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{5,29}$", var.service_account_account_id))
    error_message = "service_account_account_id must be 6-30 characters, lowercase letters, digits and hyphens, starting with a letter."
  }
}

variable "enable_break_glass_access" {
  type        = bool
  description = "Whether to mint a user-managed service account key. Leave false unless a system genuinely cannot use Workload Identity Federation, the key lands in Terraform state"
  default     = false
}

variable "break_glass_key_keepers" {
  type        = map(string)
  description = "Arbitrary values that mint a new break-glass key when changed (e.g. the id of a time_rotating resource). Only used when enable_break_glass_access is true"
  default     = {}

  validation {
    condition     = alltrue([for v in values(var.break_glass_key_keepers) : length(v) > 0])
    error_message = "break_glass_key_keepers values must not be empty strings."
  }
}
