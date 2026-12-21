output "public_ip" {
  value = aws_instance.tf
}

output "sg" {
  value = aws_security_group.tf_sg
}