data "terraform_remote_state" "platform" {

  backend = "remote"

  config = {
    organization = "shani_websites"

    workspaces = {
      name = "category-0002"
    }
  }
}

module "laravel_app" {

  source = "../../shared/laravel-app"

  name = var.name

  db_name = data.terraform_remote_state.platform.outputs.rds_db_name

  ami_id        = var.ami_id
  instance_type = var.instance_type

  vpc_id = data.terraform_remote_state.platform.outputs.vpc_id

  subnet_ids = data.terraform_remote_state.platform.outputs.public_subnet_ids

  app_security_group_id = data.terraform_remote_state.platform.outputs.app_security_group_id

  alb_security_group_id = data.terraform_remote_state.platform.outputs.alb_security_group_id

  rds_secret_arn = data.terraform_remote_state.platform.outputs.rds_secret_arn

  s3_bucket_name = data.terraform_remote_state.platform.outputs.s3_bucket_name

  s3_bucket_arn = data.terraform_remote_state.platform.outputs.s3_bucket_arn


  ssh_allowed_cidr = var.ssh_allowed_cidr

  target_group_arn = aws_lb_target_group.woovimovie.arn

  desired_capacity = var.desired_capacity
  max_size         = var.max_size
  min_size         = var.min_size

  key_name = var.key_name

  user_data = file("./user-data.sh")

  tags = var.tags
}

module "cloudfront" {

  source = "../../shared/cloudfront"

  name = var.name

  cloudfront_name = var.cloudfront_name

  alb_dns_name = data.terraform_remote_state.platform.outputs.alb_dns_name

  acm_certificate_arn = aws_acm_certificate_validation.woovimovie.certificate_arn

  aliases = var.aliases

  s3_bucket_arn = data.terraform_remote_state.platform.outputs.s3_bucket_arn

  tags = var.tags
}
