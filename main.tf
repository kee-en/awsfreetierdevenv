terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

data "aws_ami" "ubuntu_lts" {
  most_recent = true

  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

module "key_pair" {
  source            = "./modules/key_pair"
  resource_name     = var.resource_name
  public_key        = var.public_key
  existing_key_name = var.existing_key_name
  tags              = local.common_tags
}

module "security_group" {
  source = "./modules/security_group"

  resource_name = var.resource_name
  ssh_cidr      = var.ssh_cidr
  tags          = local.common_tags
}

module "ec2_instance" {
  source            = "./modules/ec2_instance"
  resource_name     = var.resource_name
  security_group_id = module.security_group.id
  ami               = data.aws_ami.ubuntu_lts.id
  instance_type     = var.instance_type
  key_name          = module.key_pair.name
  root_volume_size  = var.root_volume_size
  user_data         = local.user_data
  tags              = local.common_tags
}

resource "aws_eip" "website" {
  domain   = "vpc"
  instance = module.ec2_instance.id
  tags     = merge(local.common_tags, { Name = "${var.resource_name}-eip" })
}

locals {
  common_tags = {
    env   = var.env
    owner = var.owner
  }

  user_data = <<-EOF
    #!/bin/bash
    set -euxo pipefail

    export DEBIAN_FRONTEND=noninteractive
    apt-get update
    apt-get install -y git curl wget unzip build-essential \
      python3 python3-pip python3-venv ca-certificates

    install -d -m 0755 /opt/dev
    cat > /opt/dev/README.txt <<'INFO'
    Free-tier Ubuntu development box

    Available tools: git, curl, wget, unzip, GCC/build-essential,
    Python 3 and pip/venv.
    INFO
  EOF
}
