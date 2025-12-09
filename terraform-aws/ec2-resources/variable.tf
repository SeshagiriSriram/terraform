variable "ami_id" {
  default = "ami-0f1dcc636b69a6438"
}
variable "availability_zone" {
  default = "ap-south-1b"
}

variable "key_name" {
  description = "The name of the AWS key pair to use for EC2"
  type        = string
}

variable "instance_type" {
  default = "t2.micro"
}
variable "vpc_id" {
  type = string
}
variable "security_group_id" {
  type = string
}
variable "public_subnet_id" {
  type = string
}