output "sql_connection_name" {
  value = google_sql_database_instance.db_instance.connection_name
}

output "sql_private_ip" {
  value     = google_sql_database_instance.db_instance.private_ip_address
  sensitive = true
}