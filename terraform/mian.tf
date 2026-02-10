module "network" {
  source = "./modules/network"
  env_name = var.env_name
  vpc_cidr = var.vpc_cidr
  public_subnets = var.public_subnets
}

module "compute" {
  source = "./modules/compute"
  env_name     = var.env_name
  ami_id      = var.ami_id
  instance_type = var.instance_type
  vpc_id      = module.network.vpc_id
  subnet_id   = module.network.public_subnet_ids["sn1"].id

  depends_on = [ module.network ]
}
