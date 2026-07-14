module "security" {
  source = "./modules/security"
}

data "aws_ami" "ubuntu" {
  most_recent = true

  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "web" {
  ami                    = "ami-001e7cc215773c7fb"
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [module.security.security_group_id]

  tags = {
    Name = var.instance_name
  }
}
