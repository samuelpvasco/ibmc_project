locals {
  image_id = "${var.release}-${formatdate("YYYYMMDDhhmmss", timestamp())}"
} 

data "amazon-ami" "ubuntu" {
  filters = {
    virtualization-type = "hvm"
    name               = "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"
    root-device-type   = "ebs"
  }

  most_recent = true
  owners      = ["099720109477"] # Canonical
  region      = var.aws_region
}

source "amazon-ebs" "ubuntu" {
  ami_name      = replace("ibmc-ecs-${local.image_id}", ".", "-")
  instance_type = "t3.micro"
  region        = var.aws_region
  source_ami    = data.amazon-ami.ubuntu.id
  ssh_username  = var.ssh_username


  tags = {
    OS = "ubuntu"
    Release = "ubuntu-${local.image_id}"
    Base_ami_name = data.amazon-ami.ubuntu.name

  }
}