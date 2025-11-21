variable "env" {
  description = "this is env variable"
    type = string
}



variable "bucket_name" {
  description = "this is bucket name "
    type = string
}

variable "instance_count" {
  description = "This is the ec2 instance number"
  type =number  
}

variable "instance_type" {
   description = "This is the ec2 instance Type"
  type = string
}

variable "ec2_ami_id"{
  description = "This is ec2_ami_id"
  type = string
}

variable "hash_key" {
  description = "THis is the Hash key for dyanamodb table"
  type = string
}