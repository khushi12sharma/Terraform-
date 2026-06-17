# VPC
resource "aws_vpc" "stw_vpc" {
  cidr_block = var.cidr_block

  tags = {
    Name = var.vpc_tag
  }
}

# Internet Gateway
resource "aws_internet_gateway" "stw_gw" {
  vpc_id = aws_vpc.stw_vpc.id

  tags = {
    Name = "stw-igw"
  }
}

# Private Subnet
resource "aws_subnet" "stw_subnet_private_1" {
  vpc_id            = aws_vpc.stw_vpc.id
  cidr_block        = var.prvt_subnet_cidr_block
  availability_zone = var.availability_zone

  tags = {
    Name = var.private_subnet_tag
  }
}

# Public Subnet
resource "aws_subnet" "stw_subnet_public_1" {
  vpc_id                  = aws_vpc.stw_vpc.id
  cidr_block              = var.public_subnet_cidr_block
  map_public_ip_on_launch = true
  availability_zone       = var.availability_zone

  tags = {
    Name = var.public_subnet_tag
  }
}

# Public Route Table
resource "aws_route_table" "stw_rt_public" {
  vpc_id = aws_vpc.stw_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.stw_gw.id
  }

  tags = {
    Name = "public-route-table"
  }
}

# Public Route Table Association
resource "aws_route_table_association" "stw_rta_public_1" {
  subnet_id      = aws_subnet.stw_subnet_public_1.id
  route_table_id = aws_route_table.stw_rt_public.id
}

# Private Route Table
resource "aws_route_table" "stw_rt_private" {
  vpc_id = aws_vpc.stw_vpc.id

  tags = {
    Name = "private-route-table"
  }
}

# Private Route Table Association
resource "aws_route_table_association" "stw_rta_private_1" {
  subnet_id      = aws_subnet.stw_subnet_private_1.id
  route_table_id = aws_route_table.stw_rt_private.id
}

# Security Group
resource "aws_security_group" "security_group" {
  name        = "windows-sg"
  description = "Allow RDP and SSH"
  vpc_id      = aws_vpc.stw_vpc.id

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "windows-sg"
  }
}

# Windows EC2 Instance
resource "aws_instance" "linux" {
  ami                    = "ami-0521cb2d60cfbb1a6"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.stw_subnet_public_1.id
  vpc_security_group_ids = [aws_security_group.security_group.id]
#   key_name               = "my_aws_key"

  tags = {
    Name = "linux-instance"
  }
}