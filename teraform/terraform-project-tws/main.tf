#dev infrastructure
module "dev-infra"{
    source = "./infra-app"
    env = "dev"
    bucket_name = "dev-bucket"
    instance_count = 1
    instance_type = "t2.micro"
    ec2_ami_id = "ami-0360c520857e3138f"
    hash_key = "student_id"
}

#prd infrastructure
module "prd-infra"{
    source = "./infra-app"
    env = "prd"
    bucket_name = "prd-bucket"
    instance_count = 2
    instance_type = "t2.small"
    ec2_ami_id = "ami-0360c520857e3138f"
    hash_key = "student_id"
}