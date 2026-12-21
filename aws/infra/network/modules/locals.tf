locals {
  vpc_cidr = "10.0.0.0/16"

  public_subnets = {
    public-a = {
      availability_zone = "ap-northeast-2a"
      cidr_block        = "10.0.0.0/24"
    }
    public-b = {
      availability_zone = "ap-northeast-2b"
      cidr_block        = "10.0.1.0/24"
    }
  }

  private_app_subnets = {
    private-app-a = {
      availability_zone = "ap-northeast-2a"
      cidr_block        = "10.0.16.0/20"
    }
    private-app-b = {
      availability_zone = "ap-northeast-2b"
      cidr_block        = "10.0.32.0/20"
    }
    private-app-c = {
      availability_zone = "ap-northeast-2c"
      cidr_block        = "10.0.48.0/20"
    }
  }

  private_db_subnets = {
    private-db-a = {
      availability_zone = "ap-northeast-2a"
      cidr_block        = "10.0.2.0/24"
    }
    private-db-b = {
      availability_zone = "ap-northeast-2b"
      cidr_block        = "10.0.3.0/24"
    }
  }

  interface_endpoints = toset([
    "ecr.api",
    "ecr.dkr",
    "eks-auth",
    "logs",
    "monitoring",
    "ssm",
    "ssmmessages",
    "sts",
  ])

  endpoint_subnet_keys = toset([
    "private-app-a",
    "private-app-b",
  ])
}
