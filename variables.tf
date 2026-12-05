variable "resource_name" {
  type        = string
  description = "Prefix used for AWS resource names"
  default     = "dev-env"
}

variable "env" {
  type    = string
  default = "development"
}

variable "owner" {
  type    = string
  default = "kiendolorfo@icloud.com"
}

variable "aws_region" {
  type        = string
  description = "AWS region in which to deploy"
  default     = "ap-southeast-1"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t2.micro"
}

variable "root_volume_size" {
  type        = number
  description = "Root EBS volume size in GiB"
  default     = 8

  validation {
    condition     = var.root_volume_size >= 8
    error_message = "The root volume must be at least 8 GiB."
  }
}

variable "public_key" {
  type        = string
  description = "Public SSH key to create an EC2 key pair"
  default     = null
  sensitive   = true
}

variable "existing_key_name" {
  type        = string
  description = "Name of an existing EC2 key pair; used when public_key is not set"
  default     = null
}

variable "ssh_cidr" {
  type        = string
  description = "IPv4 CIDR allowed to connect over SSH"
  default     = "0.0.0.0/0"
}