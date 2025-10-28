module "vpc" {
  source                 = "./modules/vpc"
  vpc_cidr_block         = var.vpc_cidr_block
  three_tier_vpc_tags    = var.vpc_tags
  web_tier_subnet_cidrs  = var.web_tier_subnet_cidrs
  app_tier_subnets_cidrs = var.app_tier_subnet_cidrs
  db_tier_subnets_cidrs  = var.db_tier_subnet_cidrs
  three_tier_igw_tags    = var.igw_tags
}

module "security-groups" {
  source = "./modules/security-groups"
  vpc_id = module.vpc.vpc_id
}

# Module for Network ACLs (commented out for now)
module "nacls" {
  source         = "./modules/nacls"
  vpc_id         = module.vpc.vpc_id
  vpc_cidr_block = var.vpc_cidr_block
  web_subnet_ids = module.vpc.web_tier_subnet_ids
  app_subnet_ids = module.vpc.app_tier_subnet_ids
  db_subnet_ids  = module.vpc.db_tier_subnet_ids
}
