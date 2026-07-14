output "instance_id" {
  value = aws_instance.web.id
}

output "public_ip" {
  value = aws_instance.web.public_ip
}

output "public_dns" {
  value = aws_instance.web.public_dns
}

resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory"

  content = <<EOF
[web]
${aws_instance.web.public_ip} ansible_user=ubuntu ansible_ssh_private_key_file=~/terraform-key.pem
EOF
}
