output "load_balancer_id" {
  description = "ID of the Application Load Balancer"
  value       = aws_lb.main.id
}

output "load_balancer_arn" {
  description = "ARN of the Application Load Balancer"
  value       = aws_lb.main.arn
}

output "load_balancer_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.main.dns_name
}

output "listener_arn" {
  description = "ARN of the HTTPS ALB listener"
  value       = try(aws_lb_listener.https[0].arn, null)
}

output "http_listener_arn" {
  description = "ARN of the HTTP ALB listener"
  value       = aws_lb_listener.http.arn
}

output "alb_arn" {
  description = "ARN of the Application Load Balancer"
  value       = aws_lb.main.arn
}

output "dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.main.dns_name
}

output "zone_id" {
  description = "Route 53 hosted zone ID of the Application Load Balancer"
  value       = aws_lb.main.zone_id
}

output "https_listener_arn" {
  description = "ARN of the HTTPS ALB listener"
  value       = try(aws_lb_listener.https[0].arn, null)
}
