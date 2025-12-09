resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}
resource "aws_key_pair" "generated" {
  key_name   = "webserver-key"
  public_key = tls_private_key.ssh_key.public_key_openssh
}
