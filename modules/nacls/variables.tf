variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  type        = string
}

variable "web_subnet_ids" {
  description = "List of web tier subnet IDs"
  type        = list(string)
}

variable "app_subnet_ids" {
  description = "List of app tier subnet IDs"
  type        = list(string)
}

variable "db_subnet_ids" {
  description = "List of db tier subnet IDs"
  type        = list(string)
}
