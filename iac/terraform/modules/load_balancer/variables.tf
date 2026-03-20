variable "project_name" {
  type        = string
  description = "Project name"
}
variable "vpc_id" {
  type        = string
  description = "The VPC ID where the ALB belongs"
}

variable "subnet_public_1_id" {
  type        = string
  description = "the first subnet ID"
}

variable "subnet_public_2_id" {
  type        = string
  description = "the second subnet ID"
}

variable "alb_sg_id" {
  type        = string
  description = "The application load balancer security group id"
}
