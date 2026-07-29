data "aws_vpc" "default" {
  default = true
}

data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_subnet" "default" {
  for_each = toset(slice(data.aws_availability_zones.available.names, 0, 2))

  vpc_id = data.aws_vpc.default.id

  availability_zone = each.value

  default_for_az = true
}

data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}