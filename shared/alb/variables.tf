variable "vpc_id" {
  description = "VPC ID where the ALB will be created"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the ALB"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security groups attached to the ALB"
  type        = list(string)
}

variable "target_port" {
  description = "Port on which the target application listens"
  type        = number
  default     = 80
}

variable "target_protocol" {
  description = "Protocol used between the ALB and targets"
  type        = string
  default     = "HTTP"
}

variable "listener_port" {
  description = "Port on which the ALB listener listens"
  type        = number
  default     = 80
}

variable "listener_protocol" {
  description = "Protocol for the ALB listener"
  type        = string
  default     = "HTTP"
}

variable "health_check_path" {
  description = "Health check path for the target group"
  type        = string
  default     = "/"
}

variable "target_type" {
  description = "Target type for the target group"
  type        = string
  default     = "instance"
}

variable "name" {
  description = "Name of the Application Load Balancer"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the ALB and related resources"
  type        = map(string)
  default     = {}
}

variable "https_listener_port" {
  description = "Port on which the HTTPS ALB listener listens"
  type        = number
  default     = 443
}

variable "acm_certificate_arn" {
  description = "ACM certificate ARN for the HTTPS ALB listener"
  type        = string
  default     = null
}

variable "additional_certificate_arn" {
  description = "Additional ACM certificate ARN for the HTTPS ALB listener"
  type        = string
  default     = null
}
