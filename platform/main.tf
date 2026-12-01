data "aws_caller_identity" "current" {}

data "aws_acm_certificate" "rushtv" {
  domain      = "rushtv.vip"
  statuses    = ["ISSUED"]
  most_recent = true
}

module "networking" {
  source = "../shared/networking"

  vpc_cidr_block            = var.vpc_cidr_block
  aws_region                = var.aws_region
  public_subnet_cidr_block  = var.public_subnet_cidr_block
  private_subnet_cidr_block = var.private_subnet_cidr_block
  aws_azs                   = var.aws_azs
}


module "alb" {
  source = "../shared/alb"

  name = var.name

  vpc_id = module.networking.vpc_id

  public_subnet_ids = [
    module.networking.public_subnet_1_id,
    module.networking.public_subnet_2_id
  ]

  security_group_ids = [
    module.networking.alb_security_group_id
  ]

  listener_port     = 80
  listener_protocol = "HTTP"
  
 
  https_listener_port = 443

  acm_certificate_arn = data.aws_acm_certificate.rushtv.arn
  tags = var.tags
}


module "rds" {
  source = "../shared/rds"

  vpc_id = module.networking.vpc_id

  private_subnet_ids = module.networking.private_subnet_ids

  app_security_group_id = module.networking.app_security_group_id

  name = var.name

  username = var.username

  db_instance_class     = var.db_instance_class
  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage
  storage_type          = var.storage_type

  engine         = var.engine
  engine_version = var.engine_version
  db_port        = var.db_port

  publicly_accessible        = var.publicly_accessible
  multi_az                   = var.multi_az
  deletion_protection        = var.deletion_protection
  skip_final_snapshot        = var.skip_final_snapshot
  auto_minor_version_upgrade = var.auto_minor_version_upgrade
  copy_tags_to_snapshot      = var.copy_tags_to_snapshot

  tags = var.tags
}


module "s3" {
  source = "../shared/s3"

  bucket_name = var.bucket_name

  noncurrent_version_expiration_days = var.noncurrent_version_expiration_days

  force_destroy = var.force_destroy

  cloudfront_distribution_arn = null

  tags = var.tags
}
