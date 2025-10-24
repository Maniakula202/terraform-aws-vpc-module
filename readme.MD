# Terraform VPC Module

This module creates the following resources.

* VPC
* IGW
* 2 Public subnets in us-east-1a and us-east-1b AZ
* 2 Private subnets in us-east-1a and us-east-1b AZ
* 2 Database subnets in us-east-1a and us-east-1b AZ
* Public Route table
* Private Route table
* Database Route table
* EIP for NAT
* NAT Gateway in public subnet 1a az
* IGW route is added to public route table
* NAT gateway route to private and database route tables
* Route table association with subnets
* VPC to default VPC peering
* Public route table to default VPC route
* Default VPC main route table to created VPC route

### Inputs
* project (Required) - User must supply the project name to specify the project 
* environment (Required) - User must supply the environment name to specify the environment
* vpc_cidr (Required) - User must supply the vpc_cidr to specify the vpc subnet
* vpc_tags (Optional) - User need to supply the vpc_tags if they want to add additional tags
* igw_tags (Optional) - User need to supply the igw_tags if they want to add additional tags
* public_subnet_cidr (Required) - User must supply the public subnet cidr list 
* public_subnet_cidr_tags (Optional) - User need to supply the public_subnet_cidr_tags if they want to add additional tags
* private_subnet_cidr (Required) - User must supply the private subnet cidr list
* private_subnet_cidr_tags (Optional) - ser need to supply the private_subnet_cidr_tags if they want to add additional tags
* database_subnet_cidr (Required) - User must supply the database subnet cidr list
* database_subnet_cidr_tags (Optional) - ser need to supply the database_subnet_cidr_tags if they want to add additional tags
* public_route_tags (Optional) - User need to supply the public_route_tags if they want to add additional tags
* private_route_tags (Optional) - User need to supply the private_route_tags if they want to add additional tags
* database_route_tags (Optional) - User need to supply the database_route_tags if they want to add additional tags
* eip_tags (Optional) - User need to supply the eip_tags if they want to add additional tags
* nat_tags (Optional) - User need to supply the nat_tags if they want to add additional tags
* vpc_peering_required (Optional) - By default it will be true, I will enable the peering connection between crated VPC and default VPC

### Outputs
* vpc_id - Lists the VPC id 
* default_vpc_id - Supply the default VPC vpc_id
* public_subnet_ids - Supply the public_subnet_ids of the public subnets
* private_subnet_ids - Supply the private_subnet_ids of the private subnets
* database_subnet_ids - Supply the database_subnet_ids of the database subnets