variable "project_name" {
  type        = string
  description = "The project name"
}

variable "instance_type" {
  type        = string
  description = "The EC2 instance type"
  default     = "t3.micro"
}

variable "ami_id" {
  type        = string
  description = "The AMI that the EC2 instance will run"
}

variable "ec2_sg_id" {
  type        = string
  description = "The EC2 security group id"
}

variable "iam_instance_profile_arn" {
  type        = string
  description = "the IAM profile that the EC2 will use"
}

variable "subnet_public_1_id" {
  type        = string
  description = "The first subnet ID"
}

variable "subnet_public_2_id" {
  type        = string
  description = "The second subnet ID"
}