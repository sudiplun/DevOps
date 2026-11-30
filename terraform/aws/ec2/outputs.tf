output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.this.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.this.public_ip
}

output "instance_public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.this.public_dns
}

output "instance_type" {
  description = "EC2 instance type (vCPU / memory)"
  value       = aws_instance.this.instance_type
}

output "security_group_id" {
  description = "ID of the instance security group"
  value       = aws_security_group.instance.id
}

output "ssh_command" {
  description = "SSH command to connect to the instance (requires key_name to be set)"
  value       = "ssh ec2-user@${aws_instance.this.public_ip}"
}
