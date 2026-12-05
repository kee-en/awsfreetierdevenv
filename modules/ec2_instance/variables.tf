variable "ami" {
  type = string
}
variable "instance_type" {
  type = string
}
variable "tags" {
  type = map(string)
}
variable "resource_name" {
  type = string
}
variable "key_name" {
  type    = string
  default = null
}
variable "security_group_id" {
  type = string
}
variable "root_volume_size" {
  type    = number
  default = 8
}
variable "user_data" {
  type    = string
  default = null
}