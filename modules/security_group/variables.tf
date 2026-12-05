variable "resource_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "ssh_cidr" {
  type    = string
  default = "0.0.0.0/0"
}
