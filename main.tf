provider "aws" {
  region = "ap-south-1"
}

# Security Group
resource "aws_security_group" "ec2_sg" {
  name        = "ec2FirstInstance-sg"
  description = "Allow SSH access"

  ingress {
    description = "SSH from trusted administrator CIDR"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance
resource "aws_instance" "ec2FirstInstance" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  tags = {
    Name = "Terraform-EC2-Instance1-New"
  }
}
