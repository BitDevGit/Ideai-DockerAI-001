variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "database_name" {
  description = "Name of the PostgreSQL database"
  type        = string
  default     = "osint_db"
}

variable "database_username" {
  description = "Username for PostgreSQL database"
  type        = string
  default     = "osint_user"
}

variable "database_password" {
  description = "Password for PostgreSQL database"
  type        = string
  sensitive   = true
}

