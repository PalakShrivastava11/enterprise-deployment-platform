
output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.enterprise_server.id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.enterprise_server.public_ip
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.enterprise_sg.id
}

output "iam_role_name" {
  description = "Name of the IAM role attached to EC2"
  value       = aws_iam_role.ec2_ssm_role.name
}

output "iam_instance_profile_name" {
  description = "Name of the IAM instance profile"
  value       = aws_iam_instance_profile.ec2_ssm_profile.name
}
