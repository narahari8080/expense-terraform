module "security_group" {
    source = "../terraform-aws-securitygroup-module"
    project_name = var.project_name
    environment = var.environment
    sg_name = var.sg_name
    vpc_id = module.vpc.vpc_id
    common_tags = var.common_tags
    sg_tags = var.mysql_sg_tags
}

