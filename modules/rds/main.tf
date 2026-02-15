# -----------------------
# DB Subnet Group
# -----------------------
resource "aws_db_subnet_group" "this" {
  name       = "${var.env}-db-subnet-group"
  subnet_ids = var.private_db_subnets

  tags = {
    Name = "${var.env}-db-subnet-group"
  }
}

# -----------------------
# Security Group for RDS
# -----------------------
resource "aws_security_group" "rds" {
  name        = "${var.env}-rds-sg"
  description = "Allow PostgreSQL from app tier only"
  vpc_id      = var.vpc_id

  ingress {
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [var.app_security_group_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.env}-rds-sg"
  }
}

# -----------------------
# RDS Instance
# -----------------------
resource "aws_db_instance" "this" {
  identifier              = "${var.env}-postgres"
  engine                  = "postgres"
  engine_version          = "15"
  instance_class          = var.instance_class

  allocated_storage       = 20
  max_allocated_storage   = 100
  storage_type            = "gp3"

  username                = var.db_username
  password                = var.db_password

  db_subnet_group_name    = aws_db_subnet_group.this.name
  vpc_security_group_ids  = [aws_security_group.rds.id]

  publicly_accessible     = false
  multi_az                = var.multi_az
  skip_final_snapshot     = true
  deletion_protection     = false

  backup_retention_period = 7

  tags = {
    Environment = var.env
  }
}
