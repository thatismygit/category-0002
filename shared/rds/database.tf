resource "aws_db_instance" "main" {
  engine         = var.engine
  engine_version = var.engine_version
  instance_class = var.db_instance_class

  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage
  storage_type          = var.storage_type
  storage_encrypted     = true

  db_name  = "${var.name}db"
  username = var.username

  manage_master_user_password = true

  port = var.db_port

  db_subnet_group_name = aws_db_subnet_group.main.name

  vpc_security_group_ids = [
    aws_security_group.rds.id
  ]

  publicly_accessible = var.publicly_accessible
  multi_az            = var.multi_az

  deletion_protection = var.deletion_protection
  skip_final_snapshot = var.skip_final_snapshot

  auto_minor_version_upgrade = var.auto_minor_version_upgrade
  copy_tags_to_snapshot       = var.copy_tags_to_snapshot

}