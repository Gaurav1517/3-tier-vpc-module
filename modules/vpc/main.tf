# VPC Creation
resource "aws_vpc" "three_tier_vpc" {
  cidr_block = var.vpc_cidr_block
  tags       = var.three_tier_vpc_tags
}

# Web Tier Subnet Creation
resource "aws_subnet" "web_tier_subnets" {
  vpc_id                  = aws_vpc.three_tier_vpc.id
  count                   = length(var.web_tier_subnet_cidrs)
  cidr_block              = var.web_tier_subnet_cidrs[count.index]
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true
  tags = {
    Name = "web-tier-subnet-${count.index + 1}"
  }
}

# App Tier Subnet Creation
resource "aws_subnet" "app_tier_subnets" {
  vpc_id            = aws_vpc.three_tier_vpc.id
  count             = length(var.app_tier_subnets_cidrs)
  cidr_block        = var.app_tier_subnets_cidrs[count.index]
  availability_zone = data.aws_availability_zones.available.names[count.index]
  tags = {
    Name = "app-tier-subnet-${count.index + 1}"
  }
}

# DB Tier Subnet Creation
resource "aws_subnet" "db_tier_subnets" {
  vpc_id            = aws_vpc.three_tier_vpc.id
  count             = length(var.db_tier_subnets_cidrs)
  cidr_block        = var.db_tier_subnets_cidrs[count.index]
  availability_zone = data.aws_availability_zones.available.names[count.index]
  tags = {
    Name = "db-tier-subnet-${count.index + 1}"
  }
}

# Internet Gateway Creation
resource "aws_internet_gateway" "three_tier_igw" {
  vpc_id = aws_vpc.three_tier_vpc.id
  tags = {
    Name = var.three_tier_igw_tags
  }
}

# Route Table for Web Tier Subnets
resource "aws_route_table" "web_tier_rt" {
  vpc_id = aws_vpc.three_tier_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.three_tier_igw.id
  }
  tags = {
    Name = "web-tier-rt"
  }
}

# Associate Route Table with Web Tier Subnets
resource "aws_route_table_association" "web_tier_rt_assoc" {
  count          = length(aws_subnet.web_tier_subnets)
  subnet_id      = aws_subnet.web_tier_subnets.*.id[count.index]
  route_table_id = aws_route_table.web_tier_rt.id
}

# NAT Gateway EIP for App Tier
resource "aws_eip" "app_nat_eip" {
  domain = "vpc"
  tags = {
    Name = "app-tier-nat-eip"
  }
}

# NAT Gateway for App Tier
resource "aws_nat_gateway" "app_tier_nat_gw" {
  allocation_id = aws_eip.app_nat_eip.id
  subnet_id     = aws_subnet.web_tier_subnets[0].id
  tags = {
    Name = "app-tier-nat-gw"
  }
}

# NAT Gateway EIP for DB Tier
resource "aws_eip" "db_nat_eip" {
  domain = "vpc"
  tags = {
    Name = "db-tier-nat-eip"
  }
}

# NAT Gateway for DB Tier
resource "aws_nat_gateway" "db_tier_nat_gw" {
  allocation_id = aws_eip.db_nat_eip.id
  subnet_id     = aws_subnet.web_tier_subnets[1].id
  tags = {
    Name = "db-tier-nat-gw"
  }
}

# Route Table for App Tier Subnets
resource "aws_route_table" "app_tier_rt" {
  vpc_id = aws_vpc.three_tier_vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.app_tier_nat_gw.id
  }
  tags = {
    Name = "app-tier-rt"
  }
}

# Associate Route Table with App Tier Subnets
resource "aws_route_table_association" "app_tier_rt_assoc" {
  count          = length(aws_subnet.app_tier_subnets)
  subnet_id      = aws_subnet.app_tier_subnets.*.id[count.index]
  route_table_id = aws_route_table.app_tier_rt.id
}

# Route Table for DB Tier Subnets
resource "aws_route_table" "db_tier_rt" {
  vpc_id = aws_vpc.three_tier_vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.db_tier_nat_gw.id
  }
  tags = {
    Name = "db-tier-rt"
  }
}

# Associate Route Table with DB Tier Subnets
resource "aws_route_table_association" "db_tier_rt_assoc" {
  count          = length(aws_subnet.db_tier_subnets)
  subnet_id      = aws_subnet.db_tier_subnets.*.id[count.index]
  route_table_id = aws_route_table.db_tier_rt.id
}

# VPC Flow Logs for monitoring
resource "aws_cloudwatch_log_group" "vpc_flow_logs" {
  name              = "/aws/vpc/flowlogs/${aws_vpc.three_tier_vpc.id}"
  retention_in_days = 30
}

resource "aws_flow_log" "vpc_flow_log" {
  iam_role_arn    = aws_iam_role.vpc_flow_log_role.arn
  log_destination = aws_cloudwatch_log_group.vpc_flow_logs.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.three_tier_vpc.id
}

resource "aws_iam_role" "vpc_flow_log_role" {
  name = "vpc-flow-log-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "vpc-flow-logs.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy" "vpc_flow_log_policy" {
  name = "vpc-flow-log-policy"
  role = aws_iam_role.vpc_flow_log_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogGroups",
          "logs:DescribeLogStreams"
        ]
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}



