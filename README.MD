# Terraform AWS VPC

This module creates the following resources
* VPC
* IGW
* 2 Public Subnets - 1 in us-east-1a and 1 in us-east-1b AZ
* 2 Private Subnets - 1 in us-east-1a and 1 in us-east-1b AZ
* 2 Database Subnets - 1 in us-east-1a and 1 in us-east-1b AZ
* Public route table
* Private route table
* Database route table 
* 1 EIP for NAT Gateway
* NAT Gateway in Public Subnet -us-east-1a AZ
* IGW route is added to public route
* NAT gateway route is added to private and database route tables
* Route table association with subnets
* VPC to default VPC peering
* Public subnet route table from roboshop vpc to default vpc route 
* Default vpc main route table to roboshop vpc route

### Inputs 

* vpc_cidr - (Required)- User must provide CIDR for VPC.
* project_name - (Required)- User must provide name of their project.
* environment - (Required)- User must provide name of their environment.
* public_subnet_cidrs - (Required)- User must provide public_subnet_cidrs.
* private_subnet_cidrs - (Required)- User must provide private_subnet_cidrs.
* database_subnet_cidrs - (Required)- User must provide database_subnet_cidrs.
* tags - (optional) - User can supply tags 

### Outputs

* vpc_id - ID of the VPC created. 
* public_subnet_ids - Public subnet ids created


