resource "random_password" "db" {
  length  = 8
  special = false
}

output "db_password" {
  value     = random_password.db.result
  sensitive = true
}

// DONT USE IN PRODUCTION FOR PASSWORDS AND SENSITIVE STUFF
output "db_password_nonsensitive" {
  value = nonsensitive(random_password.db.result)
}
