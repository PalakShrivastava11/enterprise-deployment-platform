
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket       = "enterprise-deployment-terraform-state-bucket"
    key          = "enterprise-deployment/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-south-1"
}

# Existing EC2 instance
resource "aws_instance" "enterprise_server" {
  ami           = "ami-066c4849e6b3a1e3d"
  instance_type = "t3.micro"

  subnet_id              = "subnet-08e3936dd82f018a4"
  vpc_security_group_ids = ["sg-0aaf9d68d1bbfb4a8"]

  iam_instance_profile = "EC2-SSM-Rolw"
  key_name             = "enterprise-deployment-key"

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name = "enterprise-deployment-server"
  }

  lifecycle {
    prevent_destroy = true
  }
}

# Existing security group
resource "aws_security_group" "enterprise_sg" {
  name        = "enterprise-deployment-sg"
  description = "launch-wizard-1 created 2026-09-24T02:27:26.949Z"
  vpc_id      = "vpc-06950a70dac78f91a"

  # Allow public HTTP traffic
  ingress {
    description = "Allow HTTP traffic"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow SSH from trusted IP
  ingress {
    description = "Allow SSH from trusted IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["152.59.48.91/32"]
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    prevent_destroy = true
  }
}

# Existing IAM role
resource "aws_iam_role" "ec2_ssm_role" {
  name        = "EC2-SSM-Rolw"
  description = "Allows EC2 instances to call AWS services like CloudWatch and Systems Manager on your behalf."

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })

  lifecycle {
    prevent_destroy = true
  }
}

# Existing IAM instance profile
resource "aws_iam_instance_profile" "ec2_ssm_profile" {
  name = "EC2-SSM-Rolw"
  role = aws_iam_role.ec2_ssm_role.name

  lifecycle {
    prevent_destroy = true
  }
}

# Attach AWS Systems Manager policy
resource "aws_iam_role_policy_attachment" "ssm_core" {
  role       = aws_iam_role.ec2_ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}
