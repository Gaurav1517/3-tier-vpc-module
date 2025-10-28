output "web_tier_nacl_id" {
  description = "The ID of the web tier network ACL"
  value       = aws_network_acl.web_nacl.id
}

output "app_tier_nacl_id" {
  description = "The ID of the app tier network ACL"
  value       = aws_network_acl.app_nacl.id
}

output "db_tier_nacl_id" {
  description = "The ID of the db tier network ACL"
  value       = aws_network_acl.db_nacl.id
}
