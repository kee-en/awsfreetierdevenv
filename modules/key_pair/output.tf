output "name" {
  value = length(aws_key_pair.my_key_pair) > 0 ? aws_key_pair.my_key_pair[0].key_name : var.existing_key_name
}