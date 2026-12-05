variable "resource_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "public_key" {
  type      = string
  default   = null
  sensitive = true
}

variable "existing_key_name" {
  type    = string
  default = null
}