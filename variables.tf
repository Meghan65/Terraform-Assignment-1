#This file is responsible for variable declaration
variable "vpc_cidr" {                                 #for single VPC/single string
    type = string
    default = "10.30.0.0/20"
}
variable "vpc_tenancy" {
    type = string
  
}
variable "vpc_name" {
    type = string
  
}
variable "vpc_cidr_list" {                            #for multiple value/string, this values are for vpc
    type = list(string)
    default = [ "10.10.0.0/16","10.20.0.0/20","10.30.0.0/20" ]
  
}

#variable "vpc_name_list"{                            #passing 3 vpc names ---> method 1
    #type = list(string)
    #default = ["vpc-1","vpc-2","vpc-3"]
#}

variable "subnet_cidr_list" {                       #List of subnet CIDRs (2 per VPC = 6 total)
    type = list(string)
    default = ["10.0.1.0/24", "10.0.2.0/24", "10.1.1.0/24", "10.1.2.0/24", "10.2.1.0/24", "10.2.2.0/24"]
  
}

