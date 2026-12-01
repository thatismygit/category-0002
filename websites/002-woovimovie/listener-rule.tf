resource "aws_lb_listener_rule" "woovimovie" {

  listener_arn = data.terraform_remote_state.platform.outputs.alb_listener_arn

  priority = 200

  condition {
    host_header {
      values = var.aliases
    }
  }

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.woovimovie.arn
  }
}

resource "aws_lb_listener_certificate" "woovimovie" {
  listener_arn    = data.terraform_remote_state.platform.outputs.alb_listener_arn
  certificate_arn = aws_acm_certificate_validation.woovimovie.certificate_arn
}
