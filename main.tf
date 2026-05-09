provider "aws" {
  region = "ap-south-1"
}

# Create a Security Group
resource "aws_security_group" "terraform_sg" {
  name        = "terraform-security-group"
  description = "Allow SSH access"

  ingress {
    description = "SSH Access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
# Create EC2 Instance
resource "aws_instance" "terraform_ec2" {
  ami                    = "ami-0f5ee92e2d63afc18"
  instance_type          = "t2.micro"
  key_name               = "terraform-key"
  security_groups        = [aws_security_group.terraform_sg.name]

  tags = {
    Name = "Terraform-Server"
  }
}
