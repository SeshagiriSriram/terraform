resource "aws_instance" "webserver-ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  availability_zone = var.availability_zone 
  vpc_security_group_ids = [var.security_group_id]
  subnet_id     = var.public_subnet_id
  tags = {
    name = "web_server-ec2",
	env = "learning" 
  }
user_data = <<-EOF
#!/bin/bash
sudo yum update -y
sudo amazon-linux-extras install nginx1.12 
sudo systemctl enable nginx
sudo systemctl start nginx
sudo systemctl status nginx

EOF
}