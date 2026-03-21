variable "project_name" {
  type = string
}

variable "ecs_cluster_id" {
  type = string
}

variable "target_group_arn" {
  type = string
}

variable "api_image_url" {
  type = string
}

variable "mysql_user" {
  type    = string
  default = "church"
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
