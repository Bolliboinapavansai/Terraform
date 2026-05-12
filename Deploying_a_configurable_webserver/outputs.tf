output "public_ip" {
  value = aws_instance.EC2.public_ip
  description = "public ip of ec2 example we deployed"
}