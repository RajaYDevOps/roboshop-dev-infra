module "sg" {
    count = length(var.sg_names)
    source = "git::https://github.com/RajaYDevOps/terraform-aws-sg.git?ref=main" #why we need to use main here,need to check
    project = var.project
    environment = var.environment
    vpc_id = local.vpc_id
    sg_name = replace(var.sg_names[count.index], "_", "-")
}