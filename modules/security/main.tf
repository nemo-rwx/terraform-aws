resource "aws_security_group" "app" {
  name        = "${var.env}-app-sg"
  description = "Security group for app tier"
  vpc_id      = var.vpc_id

  # Allow HTTP (for ALB → App)
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # will tighten later with ALB SG
  }

  # Allow all outbound
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.env}-app-sg"
  }
}
