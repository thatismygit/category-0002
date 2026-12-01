# output "instance_id" {
#   description = "Laravel EC2 instance ID"
#   value       = aws_instance.main.id
# }

# output "private_ip" {
#   description = "Private IP of Laravel EC2"
#   value       = aws_instance.main.private_ip
# }

output "security_group_id" {
  description = "Laravel application security group ID"
  value       = aws_security_group.app.id
}

output "iam_role_arn" {
  description = "IAM role ARN used by Laravel EC2"
  value       = aws_iam_role.ec2.arn
}

output "iam_instance_profile_name" {
  description = "EC2 IAM instance profile name"
  value       = aws_iam_instance_profile.ec2.name
}

output "launch_template_id" {
  description = "Launch template ID"
  value       = aws_launch_template.laravel.id
}
