# VPC creation

resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
  instance_tenancy = "default"
  enable_dns_hostnames = true

  tags = merge(
    var.vpc_tags,
    local.common_tags,
    { 
      Name = local.common_name
    }
  )
}

# Internet Gateway creation

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    var.igw_tags,
    local.common_tags,
    { 
      Name = local.common_name
    }
  )
}

# Public subnet creation 

resource "aws_subnet" "public_subnet" {
  count = length(var.public_subnet_cidr)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.public_subnet_cidr[count.index]
  availability_zone = local.az_names[count.index]
  map_public_ip_on_launch = true

  tags = merge(
    var.public_subnet_cidr_tags,
    local.common_tags,
    { 
      Name = "${local.common_name}-public-${local.az_names[count.index]}" # roboshop-dev-public-us-east-1a
    }
  )
}

# Private subnet creation

resource "aws_subnet" "private_subnet" {
  count = length(var.private_subnet_cidr)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.private_subnet_cidr[count.index]
  availability_zone = local.az_names[count.index]

  tags = merge(
    var.private_subnet_cidr_tags,
    local.common_tags,
    { 
      Name = "${local.common_name}-private-${local.az_names[count.index]}" # roboshop-dev-private-us-east-1a
    }
  )
}

# Database subnet creation

resource "aws_subnet" "database_subnet" {
  count = length(var.database_subnet_cidr)
  vpc_id = aws_vpc.main.id
  cidr_block = var.database_subnet_cidr[count.index]
  availability_zone = local.az_names[count.index]

  tags = merge(
    var.database_subnet_cidr_tags,
    local.common_tags,
    { 
      Name = "${local.common_name}-database-${local.az_names[count.index]}" # roboshop-dev-database-us-east-1a
    }
  )
}

# Public Route table creation

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    var.public_route_tags,
    local.common_tags,
    { 
      Name = "${local.common_name}-public" # roboshop-dev-public
    }
  )
}

# Private Route table creation

resource "aws_route_table" "private_route_table" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    var.private_route_tags,
    local.common_tags,
    { 
      Name = "${local.common_name}-private" # roboshop-dev-private
    }
  )
}

# Database Route table creation

resource "aws_route_table" "database_route_table" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    var.database_route_tags,
    local.common_tags,
    { 
      Name = "${local.common_name}-database" # roboshop-dev-private
    }
  )
}

# Public route creation to access the internet via internet gateway

resource "aws_route" "public_route" {
  route_table_id            = aws_route_table.public_route_table.id
  destination_cidr_block    = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.igw.id
}

# Creating elastic ip for natgate way 

resource "aws_eip" "nat" {
  domain   = "vpc"

  tags = merge(
    var.eip_tags,
    local.common_tags,
    { 
      Name = "${local.common_name}-nat" # roboshop-dev-nat
    }
  )
}

# Creating nat gateway for private ip egress 

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id = aws_subnet.public_subnet[0].id

  tags = merge(
    var.nat_tags,
    local.common_tags,
    { 
      Name = "${local.common_name}" # roboshop-dev-nat
    }
  )

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.igw]
}

# Private route creation to access the internet via NAT gateway for egress

resource "aws_route" "private_route" {
  route_table_id            = aws_route_table.private_route_table.id
  destination_cidr_block    = "0.0.0.0/0"
  nat_gateway_id = aws_nat_gateway.nat.id
}

# Database route creation to access the internet via NAT gateway for egress

resource "aws_route" "database_route" {
  route_table_id            = aws_route_table.database_route_table.id
  destination_cidr_block    = "0.0.0.0/0"
  nat_gateway_id = aws_nat_gateway.nat.id
}

# Public route table associations

resource "aws_route_table_association" "public_route_table_associations" {
  count = length(var.public_subnet_cidr)
  subnet_id      = aws_subnet.public_subnet[count.index].id
  route_table_id = aws_route_table.public_route_table.id
}

# Private route table associations

resource "aws_route_table_association" "private_route_table_associations" {
  count = length(var.private_subnet_cidr)
  subnet_id      = aws_subnet.private_subnet[count.index].id
  route_table_id = aws_route_table.private_route_table.id
}

# Database route table associations

resource "aws_route_table_association" "database_route_table_associations" {
  count = length(var.database_subnet_cidr)
  subnet_id      = aws_subnet.database_subnet[count.index].id
  route_table_id = aws_route_table.database_route_table.id
}