locals {
 create_before_destroy = true
 Name = "${var.project}-${var.environment}"
 common_tags = {
    Project = var.project
    Environment = var.environment
    Terraform = true
 }
 ec2_tags = merge (
   local.common_tags,
    {
        Name = "${local.Name}-demo"

    }

 )
}