variable "vpc_cidr_block" {
  default     = "10.0.0.0/16"
  description = "vpc cidr block"
}

variable "three_tier_vpc_tags" {
  default = {
    Name = "three-tier-vpc"
  }
  description = "vpc tags"
}

variable "web_tier_subnet_cidrs" {
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  description = "web tier subnet public"
}

variable "app_tier_subnets_cidrs" {
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
  description = "app tier subnet private"
}

variable "db_tier_subnets_cidrs" {
  default     = ["10.0.5.0/24", "10.0.6.0/24"]
  description = "db tier subnet private"
}

variable "three_tier_igw_tags" {
  default     = "web_tier_igw"
  description = "igw tags"
}
