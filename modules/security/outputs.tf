output "app_sg_id" {
  description = "Security Group ID for App tier"
  value       = aws_security_group.app.id
}
