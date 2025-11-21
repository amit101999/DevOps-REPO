output  "ec2_public_ip" {
    value = aws_instance.my_instance.public_ip
    # value = aws_instance.my_instance[*].public_ip
    # since we are creating 2 instance we can use above line
}

output  "ec2_public_dns" {
    value = aws_instance.my_instance.public_dns
    # value = aws_instance.my_instance[*].public_dns
     # since we are creating 2 instance we can use above line and so on..
}

# if we use metdata that is for_each then we can use below line
# output  "ec2_public_ip" {
# value = [
# for key in aws_instance.my_instance : key.public_ip
# ] 
# }