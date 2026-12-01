output "aws_account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "vpc_id" {
  value = module.networking.vpc_id
}

output "public_subnet_ids" {
  value = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.networking.private_subnet_ids
}

output "app_security_group_id" {
  value = module.networking.app_security_group_id
}

output "alb_security_group_id" {
  value = module.networking.alb_security_group_id
}

output "alb_arn" {
  value = module.alb.alb_arn
}

output "alb_dns_name" {
  value = module.alb.dns_name
}

output "alb_zone_id" {
  value = module.alb.zone_id
}

output "rds_db_name" {
  value = module.rds.db_name
}

output "rds_secret_arn" {
  value = module.rds.master_user_secret_arn
}

output "s3_bucket_name" {
  value = module.s3.bucket_name
}

output "s3_bucket_arn" {
  value = module.s3.bucket_arn
}

output "alb_listener_arn" {
  value = module.alb.listener_arn
}

output "s3_bucket_regional_domain_name" {
  value = module.s3.bucket_regional_domain_name
}
