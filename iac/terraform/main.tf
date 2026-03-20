module "ibmc_network" {
  source = "./modules/network"

  project_name = var.project_name
}

module "ibmc_security" {
  source = "./modules/security"

  project_name = var.project_name
  vpc_id       = module.ibmc_network.vpc_id
}

module "ibmc_iam_role" {
  source = "./modules/iam"

  project_name = var.project_name
}

module "ibmc_loadbalancer" {
  source = "./modules/load_balancer"

  project_name       = var.project_name
  subnet_public_1_id = module.ibmc_network.subnet_public_1_id
  subnet_public_2_id = module.ibmc_network.subnet_public_2_id
  vpc_id             = module.ibmc_network.vpc_id
  alb_sg_id          = module.ibmc_security.alb_sg_id
}

module "ibmc_compute" {
  source = "./modules/compute"

  project_name             = var.project_name
  subnet_public_1_id       = module.ibmc_network.subnet_public_1_id
  subnet_public_2_id       = module.ibmc_network.subnet_public_2_id
  iam_instance_profile_arn = module.ibmc_iam_role.instance_profile_arn
  ec2_sg_id                = module.ibmc_security.ec2_sg_id
  ami_id                   = data.aws_ami.ibmc_ami.id
}

module "ibmc_ecr" {
  source       = "./modules/ecr"
  project_name = var.project_name
}

module "ibmc_cdn" {
  source       = "./modules/cdn"
  project_name = var.project_name
}