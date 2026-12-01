resource "aws_lb_listener_rule" "rushtv" {

  listener_arn = data.terraform_remote_state.platform.outputs.alb_listener_arn

  priority = 100

  condition {
    host_header {
      values = var.aliases
    }
  }

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.rushtv.arn
  }
}