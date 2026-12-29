
module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  # ----------------------------
  # EKS Cluster Configuration
  # ----------------------------

  name               = var.cluster_name
  kubernetes_version = var.kubernetes_version

  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  # ----------------------------
  # Cluster Endpoint Access
  # ----------------------------

  endpoint_public_access  = true
  endpoint_private_access = true

  # ----------------------------
  # Authentication
  # ----------------------------

  authentication_mode = "API_AND_CONFIG_MAP"

  # ----------------------------
  # EKS Add-ons
  # ----------------------------

  addons = {
    vpc-cni = {
      most_recent = true
    }

    kube-proxy = {
      most_recent = true
    }

    coredns = {
      most_recent = true
    }
  }

  # ----------------------------
  # Managed Node Groups
  # ----------------------------

  eks_managed_node_groups = {
    hotstar_nodes = {
      name = "hotstar-nodes"

      instance_types = var.eks_instance_types
      min_size       = var.min_size
      max_size       = var.max_size
      desired_size   = var.desired_size

      labels = {
        Environment = "dev"
        App         = "hotstar"
      }

      tags = {
        Name = "hotstar-worker-nodes"
      }
    }
  }

  # ----------------------------
  # Cluster Tags
  # ----------------------------

  tags = {
    Environment = "dev"
    Project     = "hotstar-capstone"
  }
}
