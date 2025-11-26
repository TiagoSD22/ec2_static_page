output "instance_id" {
  value       = aws_instance.web_server.id
  description = "EC2 instance ID"
}

output "public_ip" {
  value       = aws_eip.web_server.public_ip
  description = "Public IP address of the EC2 instance"
}

output "public_dns" {
  value       = aws_instance.web_server.public_dns
  description = "Public DNS name of the EC2 instance"
}

output "security_group_id" {
  value       = aws_security_group.web_server.id
  description = "Security Group ID"
}

output "ssh_command" {
  value       = "ssh -i /path/to/your/key.pem ubuntu@${aws_eip.web_server.public_ip}"
  description = "SSH command to connect to the instance"
}
