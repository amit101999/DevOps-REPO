resource "aws_key_pair" "key-pair-tf" {
    key_name = "terrakey-ec2"
    public_key = file("./terrakey-ec2.pub")
  
}
resource "aws_default_vpc" "default-vpc" {
  
}

resource aws_security_group aws_security {
  name = "automate-sg"
  description = "security group for automate ec2"
  vpc_id = aws_default_vpc.default-vpc.id

  #inbound - ingress
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    #cidar_blocks = means source ip
    cidr_blocks = ["0.0.0.0/0"]
  }
   ingress {
    from_port = 80 
    to_port = 80
    protocol = "tcp"
    #cidar_blocks = means source ip
    cidr_blocks = ["0.0.0.0/0"]
  }

  #outbound - engress
  egress{
    from_port = 0
    to_port = 0
    protocol = "-1"
  }

    tags= {
        Name :"automate-sg"
    }

}

resource "aws_instance" "my_instance" {

  count = 2
  # this means we are creating 2 instance instead of one
  # check the oytput after apply

  # now if we want to add metadata to our instance we can use like this
  # for_each = tomap({
  #   instance1 = "t2.micro"
  #   instance2 = "t2.micro"
  # })
  # now chec the output after apply this

  # one more meta argument 
  # depends_on = [ aws_security_group.aws_security , aws_key_pair.key-pair-tf ]
  # this means aws instance will be created after aws security group

  key_name = aws_key_pair.key-pair-tf.key_name
  security_groups = [aws_security_group.aws_security.name]
#   if we dont use cariable file then we can use like this
#   instance_type = "t2.micro"
#   ami = "ami-0360c520857e3138f"

# after we create vairable file we can use like this
    instance_type = var.aws_instance_type
    # now if we want to use metadata to change instance type
    # instance_type = each.value
    ami = var.ec2_ami_id
    # same way we can use other values to change the values  


    # now if we want to use user data script in ec2 instance we can use like this
    user_data = file("install-nginx.sh")

  #this is for storage 
  root_block_device {
    volume_size = 10
    # conditional expression
    # volume_size = var.env == "prod" ? 50 : 10
    volume_type = "gp3"
  }

    tags = {
        Name = "My-tf-instance"
        # now if we want to add metadata to our instance we can use like this
        # Name = each.key
    }

}