output "vpc_id" {
  description = "The ID of the created VPC"
  value       = aws_vpc.atolyevpc.id
}


output "instance_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.ec2.private_ip
}

output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.ec2.id
}

output "security_group_id" {
  description = "Security group ID for EC2 instance"
  value       = aws_security_group.http-group.id
}
