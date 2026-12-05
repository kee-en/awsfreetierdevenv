output "ssh_command" {
  description = "Example SSH command for the EC2 instance"
  value       = "ssh ubuntu@${aws_eip.website.public_ip}"
}

output "public_ip" {
  description = "Elastic public IP of the development box"
  value       = aws_eip.website.public_ip
}