variable "vpc_cidr_block" {
  default     = "10.0.0.0/16"
  description = "VPC CIDR block"
}

variable "vpc_tags" {
  default = {
    Name = "three-tier-vpc"
  }
  description = "VPC tags"
}

variable "web_tier_subnet_cidrs" {
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  description = "Web tier subnet CIDRs"
}

variable "app_tier_subnet_cidrs" {
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
  description = "App tier subnet CIDRs"
}

variable "db_tier_subnet_cidrs" {
  default     = ["10.0.5.0/24", "10.0.6.0/24"]
  description = "DB tier subnet CIDRs"
}

variable "igw_tags" {
  default     = "three_tier_igw"
  description = "Internet Gateway tags"
}
