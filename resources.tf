#Values will fetch it from terraform.tfvars file
resource "aws_vpc" "vpc_block_name" {
    count = 3                                        #create 3 vpc's(used metadata)
    cidr_block = var.vpc_cidr_list[count.index]      #Assigned 3 cidr block and it will fetch from .tfvars
    instance_tenancy = var.vpc_tenancy
    tags = {
    "Name" = "VPC = ${count.index}"                  #create 3 name for vpc's  -->method 2
    }
    
}
resource "aws_subnet" "subnet_block_name" {
    count = 3 * 2                                   #2 subnet each means total 6 subnets
    vpc_id = aws_vpc.vpc_block_name[floor(count.index/2)].id    #0/2= 0 , 1/2=0.5 (floor(0.5) = 0) = 2 subnets for 1 vpc
    cidr_block = var.subnet_cidr_list[count.index]  #List of subnet CIDRs (2 per VPC = 6 total)
    availability_zone = "ap-southeast-1a"
    tags = {
        "Name" = "subnet = ${count.index}"            #used method 2
    }
}


#vpc_id = aws_vpc.vpc_block_name[floor(count.index/2)].id 
#count.index = 0 to 5 = 6 subnets
#count.index = 0 → floor(0/2) = 0 → 1 Subnet in VPC 1 i.e vpc[0]
#count.index = 1 → floor(1/2) = 0 → 2 subnet in VPC 1 i.e vpc[0]