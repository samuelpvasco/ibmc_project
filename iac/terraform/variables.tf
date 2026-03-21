variable "aws_region" {
  type        = string
  description = "Região AWS dos recursos"
  default     = "us-east-1"
}

variable "project_name" {
  type        = string
  description = "The project name"
}

variable "api_image_url" {
  type        = string
  description = "URL da imagem da API no ECR"
}

variable "mysql_password" {
  type      = string
  sensitive = true
}

variable "mysql_root_password" {
  type      = string
  sensitive = true
}

variable "mysql_database" {
  type    = string
  default = "churchdb"
}