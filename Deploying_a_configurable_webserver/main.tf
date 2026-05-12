provider "aws" {
  region = "us-east-2"
}

resource "aws_instance" "EC2" {
  ami                         = "ami-0fe18bc3cfa53a248"
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [aws_security_group.sg.id]
  user_data                   = <<-EOF
                                        #!/bin/bash
                                        echo "heloo world" > index.html
                                        nohup busybox httpd -f -p ${var.serial_port} &
                                    EOF 
  user_data_replace_on_change = true
  tags = {
    Name = "terraform-ec2"
  }

}

resource "aws_security_group" "sg" {
  name = "terraform_security_group_example"
  ingress {
    from_port   = var.serial_port
    to_port     = var.serial_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

}