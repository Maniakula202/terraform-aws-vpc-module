# Terraform VPC Module

This module will create the VPC

### Inputs
* project - User must supply the project name to specify the project 
* environment - User must supply the environment name to specify the environment
* vpc_cidr - User must supply the vpc_cidr to specify the vpc subnet
* vpc_tags (Optional) - User need to supply the vpc_tags if they want to add additional tags
* igw_tags (Optional) - User need to supply the igw_tags if they want to add additional tags
* public_subnet_cidr - User must supply the public subnet cidr list 
* public_subnet_cidr_tags (Optional) - User need to supply the public_subnet_cidr_tags if they want to add additional tags
* private_subnet_cidr - User must supply the private subnet cidr list
* private_subnet_cidr_tags (Optional) - ser need to supply the private_subnet_cidr_tags if they want to add additional tags
* database_subnet_cidr - User must supply the database subnet cidr list
* database_subnet_cidr_tags (Optional) - ser need to supply the database_subnet_cidr_tags if they want to add additional tags
* public_route_tags (Optional) - User need to supply the public_route_tags if they want to add additional tags
* private_route_tags (Optional) - User need to supply the private_route_tags if they want to add additional tags
* database_route_tags (Optional) - User need to supply the database_route_tags if they want to add additional tags
* eip_tags (Optional) - User need to supply the eip_tags if they want to add additional tags
* nat_tags (Optional) - User need to supply the nat_tags if they want to add additional tags

### Outputs
* vpc_id - Lists the VPC id 
