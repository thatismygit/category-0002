variable "name" {
  description = "The name of the database to create when the DB instance is created"
  type        = string
}

variable "engine" {
  description = "The database engine to use"
  type        = string
}

variable "engine_version" {
  description = "The version of the database engine to use"
  type        = string
}

variable "db_instance_class" {
  description = "The instance type of the RDS instance"
  type        = string
}

variable "allocated_storage" {
  description = "The allocated storage in gigabytes"
  type        = number
}

variable "max_allocated_storage" {
  description = "The maximum allocated storage in gigabytes"
  type        = number
}

variable "username" {
  description = "The master username for the database"
  type        = string
}

variable "db_port" {
  description = "The port on which the database accepts connections"
  type        = number
}

variable "storage_type" {
  description = "The storage type to be associated with the RDS instance"
  type        = string
}

variable "vpc_id" {
  description = "The VPC ID where the RDS instance will be deployed"
  type        = string
}

variable "app_security_group_id" {
  description = "The security group ID of the application that will access the RDS instance"
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the RDS resources"
  type        = map(string)
  default     = {}
}

variable "publicly_accessible" {
  description = "Whether the RDS instance should be publicly accessible"
  type        = bool
}

variable "multi_az" {
  description = "Whether the RDS instance should be deployed in multiple availability zones"
  type        = bool
}

variable "deletion_protection" {
  description = "Whether to enable deletion protection for the RDS instance"
  type        = bool
}

variable "skip_final_snapshot" {
  description = "Whether to skip the final snapshot when deleting the RDS instance"
  type        = bool
}

variable "auto_minor_version_upgrade" {
  description = "Whether to enable automatic minor version upgrades for the RDS instance"
  type        = bool
}

variable "copy_tags_to_snapshot" {
  description = "Whether to copy tags to snapshots created from the RDS instance"
  type        = bool
}

variable "private_subnet_ids" {
  description = "A list of private subnet IDs for the RDS instance"
  type        = list(string)
}