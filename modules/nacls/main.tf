# Network ACLs (Optional Advanced Task)

# Web Tier NACL
resource "aws_network_acl" "web_nacl" {
  vpc_id = var.vpc_id

  ingress {
    protocol   = "tcp"
    rule_no    = 100
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 80
    to_port    = 80
  }

  ingress {
    protocol   = "tcp"
    rule_no    = 110
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 443
    to_port    = 443
  }

  egress {
    protocol   = "-1"
    rule_no    = 100
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 0
    to_port    = 0
  }

  tags = {
    Name = "web-tier-nacl"
  }
}

# Associate Web NACL with Web Subnets
resource "aws_network_acl_association" "web_nacl_assoc" {
  count          = length(var.web_subnet_ids)
  network_acl_id = aws_network_acl.web_nacl.id
  subnet_id      = var.web_subnet_ids[count.index]
}

# App Tier NACL
resource "aws_network_acl" "app_nacl" {
  vpc_id = var.vpc_id

  ingress {
    protocol   = "tcp"
    rule_no    = 100
    action     = "allow"
    cidr_block = var.vpc_cidr_block
    from_port  = 0
    to_port    = 65535
  }

  egress {
    protocol   = "-1"
    rule_no    = 100
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 0
    to_port    = 0
  }

  tags = {
    Name = "app-tier-nacl"
  }
}

# Associate App NACL with App Subnets
resource "aws_network_acl_association" "app_nacl_assoc" {
  count          = length(var.app_subnet_ids)
  network_acl_id = aws_network_acl.app_nacl.id
  subnet_id      = var.app_subnet_ids[count.index]
}

# DB Tier NACL
resource "aws_network_acl" "db_nacl" {
  vpc_id = var.vpc_id

  ingress {
    protocol   = "tcp"
    rule_no    = 100
    action     = "allow"
    cidr_block = var.vpc_cidr_block
    from_port  = 3306
    to_port    = 3306
  }

  egress {
    protocol   = "-1"
    rule_no    = 100
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 0
    to_port    = 0
  }

  tags = {
    Name = "db-tier-nacl"
  }
}

# Associate DB NACL with DB Subnets
resource "aws_network_acl_association" "db_nacl_assoc" {
  count          = length(var.db_subnet_ids)
  network_acl_id = aws_network_acl.db_nacl.id
  subnet_id      = var.db_subnet_ids[count.index]
}
