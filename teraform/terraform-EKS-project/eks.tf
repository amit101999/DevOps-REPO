module "eks"{
    source = "terraform-aws-modules/eks/aws"
    version = "~> 20.31"

    # cluster info - control plane
    cluster_name= local.name
    cluster_version = "1.31"

    cluster_endpoint_private_access = true


    vpc_id = module.vpc.vpc_id

    #control plan network
    subnet_ids = module.vpc.private_subnets
    control_plane_subnet_ids = module.vpc.intra_subnets

    # managed node  in the clusters

    eks_managed_node_group_defaults = {
        cluster_addons={
            vpc-cni={
                most-recent = true
            }
            kube-proxy={
                most-recent = true
            }
            core-dns={
                most-recent = true
            }
        }
        instance_types =  ["t2.micro"]
        attach_cluster_primary_security_group = true
    }

    eks_managed_node_groups = {
        my-cluster-ng={
            instance_types = ["t2.micro"]
        min_size = 1
        max_size = 2
        desired_size = 1
        # spot means which instance is free will be used 
        capacity_type = "SPOT"
        }
    }

    tags = {
        Environment = local.env
        Terraform = "true"
    }
}