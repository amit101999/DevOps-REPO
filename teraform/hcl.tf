#teraform language ka tarikfa
#block cam be output , vairable , resource , provider
# <block> <paramater> {
#     <agrument> = <Value>
# }

# eg: 
# create a file in local machine
resource local_file myfile{
    filename= "automate.txt"
    content = "hello world"
}

# now initialize the terraform
# terraform init

#validate the file
# terraform validate

#plan the file
# terraform plan

#apply the file
# terraform apply

#to destroy the file
# terraform destroy 

#to list all the state 
#  terraform state list

# now to delete the resource from state file
# terraform destroy --target=resouce_name.argument_name 
# eg terraform destroy --target=aws_instance.my_instance

#to refresh the state of terraform
# terraform state

# to check terraform state of sepecfic servie
# terraform state show instance_name.servie_name

# to remove the state 
# terraform state rm instance_name.service_name 

#now if we have som servie exsist on the aws but do not have on out state 
# terraform import instance.servie name 

# working with multiple environment it is same as git
#get all workspace
# terraform workspace list

# create new workspace
# terraform workspace new workspace_name

# select the workspace
# terraform workspace select workspace_name


