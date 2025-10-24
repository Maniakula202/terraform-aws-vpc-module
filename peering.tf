resource "aws_vpc_peering_connection" "roboshop_vpc_peer" {
    count = var.vpc_peering_required ? 1 : 0

    peer_vpc_id   = data.aws_vpc.default_vpc.id
    vpc_id        = aws_vpc.main.id

    accepter {
    allow_remote_vpc_dns_resolution = true
    }

    requester {
    allow_remote_vpc_dns_resolution = true
    }

    auto_accept = true

    tags = merge(
    local.common_tags,
    { 
      Name = "${local.common_name}-default"
    }
  )
}

resource "aws_route" "roboshop_default_peering" {
  count = var.vpc_peering_required ? 1 : 0
  route_table_id            = aws_route_table.public_route_table.id # Adding public route table
  destination_cidr_block    = data.aws_vpc.default_vpc.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.roboshop_vpc_peer[count.index].id
}

resource "aws_route" "default_roboshop_peering" {
  count = var.vpc_peering_required ? 1 : 0
  route_table_id            = data.aws_route_table.main.id # Default vpc main route table id
  destination_cidr_block    = var.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.roboshop_vpc_peer[count.index].id
}