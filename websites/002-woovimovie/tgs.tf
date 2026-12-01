resource "aws_lb_target_group" "woovimovie" {

  name     = "woovimovie-tg"
  port     = 80
  protocol = "HTTP"

  vpc_id = data.terraform_remote_state.platform.outputs.vpc_id

  target_type = "instance"

  health_check {
    enabled  = true
    path     = "/"
    protocol = "HTTP"
  }

  stickiness {
    enabled         = true
    type            = "lb_cookie"
    cookie_duration = 3600
  }

  tags = var.tags
}