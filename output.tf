#This file is responsible for to print output on terminal
output "vpc_id" {
    value = aws_vpc.vpc_block_name[*].id               #if we not use "*", then it will consider single entity
                                                       #means 1 vpc and it will throw an error, becase in our case we have created 3 vpc
}                                                      #so thats why we use "*" (splat)


