resource "aws_vpc" "ibmc_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
}

resource "aws_subnet" "ibmc_sub1" {
  vpc_id                  = aws_vpc.ibmc_vpc.id
  cidr_block              = var.subnet_public_1_cidr
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true
}

resource "aws_subnet" "ibmc_sub2" {
  vpc_id                  = aws_vpc.ibmc_vpc.id
  cidr_block              = var.subnet_public_2_cidr
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "ibmc_igw" {
  vpc_id = aws_vpc.ibmc_vpc.id
}

resource "aws_route_table" "ibmc_rt" {
  vpc_id = aws_vpc.ibmc_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.ibmc_igw.id
  }
}

resource "aws_route_table_association" "ibmc_rt_association1" {
  subnet_id      = aws_subnet.ibmc_sub1.id
  route_table_id = aws_route_table.ibmc_rt.id
}

resource "aws_route_table_association" "ibmc_rt_association2" {
  subnet_id      = aws_subnet.ibmc_sub2.id
  route_table_id = aws_route_table.ibmc_rt.id
}