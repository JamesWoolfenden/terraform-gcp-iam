project                    = "pike"
browsers                   = ["group:browsers@example.com"]
viewers                    = ["group:auditors@example.com"]
storageadmins              = ["group:storage-admins@example.com"]
oslogins                   = ["group:os-login@example.com"]
osadminlogins              = ["group:os-admin-login@example.com"]
service_account_users      = ["group:ci-runner-users@example.com"]
service_account_account_id = "ci-runner"
osadminlogin_condition = {
  title       = "bastion-hosts-only"
  description = "Limit sudo OS Login to instances whose name starts with bastion-"
  expression  = "resource.name.extract(\"/instances/{name}\").startsWith(\"bastion-\")"
}
