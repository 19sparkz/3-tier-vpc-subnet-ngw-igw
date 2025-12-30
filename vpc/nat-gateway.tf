#Create eip for Nat in Az1---
resource "aws_eip" "eip-for-nat-gatewayAz1" {
  domain = "vpc"
  tags = {
    Name = "${var.project_name}-${var.environment}-eip1"
  }
}

resource "aws_nat_gateway" "nat-gatewayAz1" {
  allocation_id = aws_eip.eip-for-nat-gatewayAz1.id
  subnet_id     = aws_subnet.public_subnet_az1.id

  tags = {
    Name = "${var.project_name}-${var.environment}-NGW"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.internet_gateway]
}

#Create eip for Nat in Az2---
resource "aws_eip" "eip-for-nat-gatewayAz2" {
  domain = "vpc"
  tags = {
    Name = "${var.project_name}-${var.environment}-eip2"
  }
}

resource "aws_nat_gateway" "nat-gatewayAz2" {
  allocation_id = aws_eip.eip-for-nat-gatewayAz2.id
  subnet_id     = aws_subnet.public_subnet_az2.id

  tags = {
    Name = "${var.project_name}-${var.environment}-NGW"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.internet_gateway]
}