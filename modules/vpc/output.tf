output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.three_tier_vpc.id
}

output "web_tier_subnet_ids" {
  description = "The IDs of the web tier subnets"
  value       = aws_subnet.web_tier_subnets[*].id
}

output "app_tier_subnet_ids" {
  description = "The IDs of the app tier subnets"
  value       = aws_subnet.app_tier_subnets[*].id
}

output "db_tier_subnet_ids" {
  description = "The IDs of the db tier subnets"
  value       = aws_subnet.db_tier_subnets[*].id
}

output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.three_tier_igw.id
}

output "app_tier_nat_gateway_id" {
  description = "The ID of the App Tier NAT Gateway"
  value       = aws_nat_gateway.app_tier_nat_gw.id
}

output "db_tier_nat_gateway_id" {
  description = "The ID of the DB Tier NAT Gateway"
  value       = aws_nat_gateway.db_tier_nat_gw.id
}

output "web_tier_route_table_id" {
  description = "The ID of the web tier route table"
  value       = aws_route_table.web_tier_rt.id
}

output "app_tier_route_table_id" {
  description = "The ID of the app tier route table"
  value       = aws_route_table.app_tier_rt.id
}

output "db_tier_route_table_id" {
  description = "The ID of the db tier route table"
  value       = aws_route_table.db_tier_rt.id
}

output "vpc_flow_log_id" {
  description = "The ID of the VPC Flow Log"
  value       = aws_flow_log.vpc_flow_log.id
}


