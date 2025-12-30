#Public Route-table for VPC
resource "aws_route_table" "Public-Route-table" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block = var.public_route_cidr
    gateway_id = aws_internet_gateway.internet_gateway.id
  }
  tags = {
    Name = "${var.project_name}-${var.environment}-publicRoute"
  }
}

#public subnet AZ1 to public route association

resource "aws_route_table_association" "public_subnet_az1_rtb_association" {
  subnet_id      = aws_subnet.public_subnet_az1.id
  route_table_id = aws_route_table.Public-Route-table.id
}

#public subnet AZ2 to public route association

resource "aws_route_table_association" "public_subnet_az2_rtb_association" {
  subnet_id      = aws_subnet.public_subnet_az2.id
  route_table_id = aws_route_table.Public-Route-table.id
}
#-------------------------

# Private Route-table for VPC (private and data subnet in AZ1)
resource "aws_route_table" "Private-Route-table" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block = var.private_route_az1_cidr
    gateway_id = aws_nat_gateway.nat-gatewayAz1.id
  }
  tags = {
    Name = "${var.project_name}-${var.environment}-privateRoute"
  }
}

#private subnet AZ1 to private route association

resource "aws_route_table_association" "private_subnet_az1_rtb_association" {
  subnet_id      = aws_subnet.private_subnet_az1.id
  route_table_id = aws_route_table.Private-Route-table.id
}

# data subnet AZ1 to private route association

resource "aws_route_table_association" "data_subnet_az1_rtb_association" {
  subnet_id      = aws_subnet.data_subnet_az1.id
  route_table_id = aws_route_table.Private-Route-table.id
}

#-------------------------

# private Route-table for VPC (private and data subnet in AZ2)
resource "aws_route_table" "Data-Route-table" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block = var.private_route_az2_cidr
    gateway_id = aws_nat_gateway.nat-gatewayAz2.id
  }
  tags = {
    Name = "${var.project_name}-${var.environment}-privateRoute"
  }
}

#private subnet AZ2 to public route association

resource "aws_route_table_association" "private_subnet_az2_rtb_association" {
  subnet_id      = aws_subnet.private_subnet_az2.id
  route_table_id = aws_route_table.Data-Route-table.id
}

# data subnet AZ2 to public route association

resource "aws_route_table_association" "data_subnet_az2_rtb_association" {
  subnet_id      = aws_subnet.data_subnet_az2.id
  route_table_id = aws_route_table.Data-Route-table.id
}