variable "env" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "private_db_subnets" {
  type = list(string)
}

variable "app_security_group_id" {
  type = string
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "multi_az" {
  type    = bool
  default = false
}
