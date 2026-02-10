resource "aws_vpc" "tf_vpc" {
  cidr_block = var.vpc_cidr
  enable_dns_support = true
  enable_dns_hostnames = true

  tags = {
    Name = "tf_vpc"
  }
}

resource "aws_subnet" "tf_pubsn" {
  for_each = var.public_subnets
  vpc_id     = aws_vpc.tf_vpc.id
  cidr_block = each.value
  availability_zone = each.key == "sn1" ? "ap-south-1a" : "ap-south-1b"
  tags = {
    Name = "${var.env_name}-tf_pubsn-${each.key}"
  }
  map_public_ip_on_launch = true

  depends_on = [ aws_vpc.tf_vpc ]
}

resource "aws_internet_gateway" "tf_igw" {
  vpc_id = aws_vpc.tf_vpc.id

  tags = {
    Name = "tf_igw"
  }
}

resource "aws_route_table" "tf_route_table_pub" {
  vpc_id   = aws_vpc.tf_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.tf_igw.id
  }

  tags = {
    Name = "tf_route_table_pub"
  }
}

resource "aws_route_table_association" "tf_route_table_association1" {
  for_each = aws_subnet.tf_pubsn
  subnet_id      = each.value.id
  route_table_id = aws_route_table.tf_route_table_pub.id
}
