variable "project" {
    type = string
}

variable "environment" {
    type = string 
}

variable "vpc_cidr" {
    type = string
}

variable "vpc_tags" {
    type = map 
    default = {}
}

variable "igw_tags" {
    type = map 
    default = {}
}

variable "public_subnet_cidr" {
    type = list 
    default = []
    description = "Please provide public subnet CIDR"
}

variable "public_subnet_cidr_tags" {
    type = map 
    default = {}
}

variable "private_subnet_cidr" {
    type = list 
    default = []
    description = "Please provide private subnet CIDR"
}

variable "private_subnet_cidr_tags" {
    type = map 
    default = {}
}

variable "database_subnet_cidr" {
    type = list 
    default = []
    description = "Please provide database subnet CIDR"
}

variable "database_subnet_cidr_tags" {
    type = map 
    default = {}
}

variable "public_route_tags" {
    type = map 
    default = {}
}

variable "private_route_tags" {
    type = map 
    default = {}
}

variable "database_route_tags" {
    type = map 
    default = {}
}

variable "eip_tags" {
    type = map 
    default = {}
}

variable "nat_tags" {
    type = map 
    default = {}
}

variable "vpc_peering_required" {
    type = bool
    default = true
}