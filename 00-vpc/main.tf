module "vpc" {
    source = "git::https://github.com/RajaYDevOps/terraform-aws-vpc.git?ref=main"  ## remote
    project = var.project
    environment = var.environment
    is_peering_required = false
}