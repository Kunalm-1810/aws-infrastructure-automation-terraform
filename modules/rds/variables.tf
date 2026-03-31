variable "vpc_id" {}
variable "private_subnets" {}
variable "db_username" {
  description = "RDS master username"
  type        = string
}
variable "db_password" {
  description = "RDS master password"
  type        = string
  sensitive   = true
}
