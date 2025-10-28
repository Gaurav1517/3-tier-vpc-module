output "web_tier_security_group_id" {
  description = "The ID of the web tier security group"
  value       = aws_security_group.web_sg.id
}

output "app_tier_security_group_id" {
  description = "The ID of the app tier security group"
  value       = aws_security_group.app_sg.id
}

output "db_tier_security_group_id" {
  description = "The ID of the db tier security group"
  value       = aws_security_group.db_sg.id
}
