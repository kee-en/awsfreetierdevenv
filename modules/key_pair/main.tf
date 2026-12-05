resource "aws_key_pair" "my_key_pair" {
  count = var.public_key != null && trimspace(var.public_key) != "" ? 1 : 0

  key_name   = "${var.resource_name}-key-pair"
  public_key = var.public_key

  tags = var.tags
}
