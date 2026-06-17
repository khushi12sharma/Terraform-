#provider variables
variable "region" {
  default = "us-east-1"
}

#vpc variables
variable "cidr_block" {
  default = "10.0.0.0/16"
}

variable "vpc_tag" {
  default = "khushi_vpc"
}

## subnet variables

variable "prvt_subnet_cidr_block" {
  default = "10.0.1.0/24"
}

variable "availability_zone" {
  default = "us-east-1a"
}

variable "public_subnet_cidr_block" {
  default = "10.0.101.0/24"
}

variable "public_subnet_tag" {
  default = "stw_subnet_public_1"
}

variable "private_subnet_tag" {
  default = "stw_subnet_private_1"
}
