output "private_key_pem" {
  value     = module.keypair.private_key_pem
  sensitive = true
}

output "key_name" {
  value = module.keypair.key_name
}

output "webserver_instance_id" {
  value = module.ec2-resources.webserver_instance_id
}

output "webserver_private_ip" {
  value = module.ec2-resources.webserver_private_ip
}

output "webserver_public_dns" {
  value = module.ec2-resources.webserver_public_dns
}

output "webserver_public_ip" {
  value = module.ec2-resources.webserver_public_ip
}