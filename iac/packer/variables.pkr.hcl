variable "ssh_username" {
    type = string
    default = "ubuntu"
    description = "Nome de usuário ssh da AMI"
}

variable "aws_region" {
    type = string
    default = "us-east-1"
    description = "Região AWS onde a AMI será criada"
}

variable "release" {
    type = string
    default = "ibmc-ami"
    description = "Versão da release da AMI"
}