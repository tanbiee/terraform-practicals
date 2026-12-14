terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.0"
    }
  }
}

provider "aws"{
  region = "ap-south-1"
}

data "aws_ssm_parameter" "ubuntu" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

resource "aws_instance" "my_server" {
  ami           = data.aws_ssm_parameter.ubuntu.value
  instance_type = "t3.micro"

  tags = {
    Name = "terraform-practical-02"
  }
}

output "instance_id" {
    value = aws_instance.my_server.id
}