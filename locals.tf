locals {
  common_name = "${var.project}-${var.environment}" #roboshop-dev
  common_tags = {
    Project = "roboshop"
    Environment = "dev"
    Terraform = true
  }
  az_names = slice(data.aws_availability_zones.available.names, 0, 2)
}