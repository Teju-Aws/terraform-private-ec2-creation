module "vpc" {
  source = "./modules/vpc"
  azs    = var.azs
}

module "iam" {
  source = "./modules/iam"
}

module "alb" {
  source         = "./modules/alb"
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
}

module "ec2" {
  source         = "./modules/ec2"
  vpc_id         = module.vpc.vpc_id
  private_subnet = module.vpc.private_subnets[0]
  alb_sg_id      = module.alb.alb_sg_id
  tg_arn         = module.alb.tg_arn

  ami_id        = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name
  iam_profile   = module.iam.instance_profile
  node_env      = var.node_env
}
