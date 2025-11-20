resource "aws_vpc" "my_vpc" {
  cidr_block = var.cidr_block
}

resource "aws_subnet" "private" {
    count = length(var.private)
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = var.private[count.index]
    availability_zone = var.avaibility_zones[count.index]
}

resource "aws_subnet" "public" {
    count = length(var.public)
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = var.private[count.index]
    availability_zone = var.avaibility_zones[count.index]
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.my_vpc.id
}

resource "aws_route_table" "rt" {
  vpc_id = aws_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_route_table_association" "public" {
  route_table_id = aws_route_table.rt.id
  count = length(var.public)
  subnet_id = aws_subnet.public[count.index]
}

resource "aws_route_table_association" "private" {
  route_table_id = aws_route_table.rt.id
  count = length(var.private)
  subnet_id = aws_subnet.private[count.index]
}