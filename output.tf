output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.vpc.vpc_id
}

output "web_tier_subnet_ids" {
  description = "The IDs of the web tier subnets"
  value       = module.vpc.web_tier_subnet_ids
}

output "app_tier_subnet_ids" {
  description = "The IDs of the app tier subnets"
  value       = module.vpc.app_tier_subnet_ids
}

output "db_tier_subnet_ids" {
  description = "The IDs of the db tier subnets"
  value       = module.vpc.db_tier_subnet_ids
}

output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = module.vpc.internet_gateway_id
}

output "app_tier_nat_gateway_id" {
  description = "The ID of the App Tier NAT Gateway"
  value       = module.vpc.app_tier_nat_gateway_id
}

output "db_tier_nat_gateway_id" {
  description = "The ID of the DB Tier NAT Gateway"
  value       = module.vpc.db_tier_nat_gateway_id
}

output "web_tier_route_table_id" {
  description = "The ID of the web tier route table"
  value       = module.vpc.web_tier_route_table_id
}

output "app_tier_route_table_id" {
  description = "The ID of the app tier route table"
  value       = module.vpc.app_tier_route_table_id
}

output "db_tier_route_table_id" {
  description = "The ID of the db tier route table"
  value       = module.vpc.db_tier_route_table_id
}

output "web_tier_security_group_id" {
  description = "The ID of the web tier security group"
  value       = module.security-groups.web_tier_security_group_id
}

output "app_tier_security_group_id" {
  description = "The ID of the app tier security group"
  value       = module.security-groups.app_tier_security_group_id
}

output "db_tier_security_group_id" {
  description = "The ID of the db tier security group"
  value       = module.security-groups.db_tier_security_group_id
}

# Natwork ACL Outputs (commented , uncomment if applicable)
output "web_tier_nacl_id" {
  description = "The ID of the web tier network ACL"
  value       = module.nacls.web_tier_nacl_id
}

output "app_tier_nacl_id" {
  description = "The ID of the app tier network ACL"
  value       = module.nacls.app_tier_nacl_id
}

output "db_tier_nacl_id" {
  description = "The ID of the db tier network ACL"
  value       = module.nacls.db_tier_nacl_id
}

output "vpc_flow_log_id" {
  description = "The ID of the VPC Flow Log"
  value       = module.vpc.vpc_flow_log_id
}
