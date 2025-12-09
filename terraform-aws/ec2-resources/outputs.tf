output "webserver_instance_id" {
  description = "Instance ID of the webserver EC2"
  value       = aws_instance.webserver-ec2.id
}

output "webserver_private_ip" {
  description = "Private IP address of the webserver EC2"
  value       = aws_instance.webserver-ec2.private_ip
}

output "webserver_public_dns" {
  description = "Public DNS name of the webserver EC2"
  value       = aws_instance.webserver-ec2.public_dns
}

output "webserver_public_ip" {
  description = "Public IP address of the webserver EC2"
  value       = aws_instance.webserver-ec2.public_ip
}