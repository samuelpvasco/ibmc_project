data "aws_ami" "ibmc_ami" {
  most_recent = true
  owners      = ["self"] # AMI da sua própria conta

  filter {
    name   = "name"
    values = ["ibmc-ecs-*"] # padrão do ami_name no Packer
  }
}
