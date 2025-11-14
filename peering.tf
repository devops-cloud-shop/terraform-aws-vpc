resource "aws_vpc_peering_connection" "default" {
  count = var.is_peering_required ? 1 : 0
  peer_vpc_id   = data.aws_vpc.default.id  #peer vpc id
  vpc_id        = aws_vpc.main.id #main vpc id

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }

  auto_accept   = true

  tags = merge(
    var.vpc_peering_tags,
    local.common_tags,
    {
        Name = "${local.common_name_suffix}-default"
    }
    )
}

# Add a route in the  VPC's public subnet route table to reach the peer VPC
resource "aws_route" "public_peering" {
  count = var.is_peering_required ? 1 : 0  
  route_table_id            = aws_route_table.public.id # ID of the route table in the main VPC
  destination_cidr_block    = data.aws_vpc.default.cidr_block # CIDR block of the peer VPC
  vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}

# Add a route in the peer VPC's route table to reach the main VPC
resource "aws_route" "default_peering" {
  count = var.is_peering_required ? 1 : 0
  route_table_id            = data.aws_route_table.main.id # ID of the route table in the peer VPC
  destination_cidr_block    = var.vpc_cidr # CIDR block of the main VPC
  vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}