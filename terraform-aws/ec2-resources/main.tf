resource "aws_instance" "webserver-ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  availability_zone      = var.availability_zone
  vpc_security_group_ids = [var.security_group_id]
  subnet_id              = var.public_subnet_id
  key_name               = var.key_name
  tags = {
    name = "web_server-ec2",
    env  = "learning"
  }
  user_data = <<-EOF
#!/bin/bash
sudo yum update -y
sudo amazon-linux-extras enable nginx1
sudo yum install -y nginx
sudo systemctl enable nginx
sudo systemctl start nginx
EOF
}