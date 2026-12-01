resource "aws_launch_template" "laravel" {

  name_prefix   = "${var.name}-instance"
  image_id      = var.ami_id
  instance_type = var.instance_type

  key_name = var.key_name

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2.name
  }

  network_interfaces {
    associate_public_ip_address = true

    security_groups = [
      var.app_security_group_id
    ]
  }

  user_data = base64encode(var.user_data)

  tag_specifications {
    resource_type = "instance"

    tags = merge(
      {
        Name = var.name
      },
      var.tags
    )
  }

  lifecycle {
    create_before_destroy = true
  }
}