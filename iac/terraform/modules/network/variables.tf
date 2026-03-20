variable "vpc_cidr" {
  type        = string
  description = "The VPC CIDR block"
  default     = "10.0.0.0/16"
}

variable "subnet_public_1_cidr" {
  type        = string
  description = "The subnet public access CIDR block"
  default     = "10.0.1.0/24"
}

variable "subnet_public_2_cidr" {
  type        = string
  description = "The subnet public access CIDR block"
  default     = "10.0.2.0/24"
}

variable "project_name" {
  type        = string
  description = "The VPC CIDR block"

}