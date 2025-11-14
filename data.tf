data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_vpc" "default" {  # here you will get the default vpc id
  default = true  
}

data "aws_route_table" "main" {  #retrieving default vpc route table id
  vpc_id = data.aws_vpc.default.id

  filter {
    name   = "association.main"
    values = ["true"]
  }
}