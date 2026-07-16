output "publicip" {
  value = aws_instance.dev_instance.public_ip
}

output "privateip" {
  value = aws_instance.dev_instance.private_ip
}

output "instanceid" {
  value = aws_instance.dev_instance.id
}

output "az" {
  value = aws_instance.dev_instance.availability_zone
}
