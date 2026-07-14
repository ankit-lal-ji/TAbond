#!/bin/bash

cd ../terraform || exit

IP=$(terraform output -raw public_ip)

cat <<EOF
[web]
$IP ansible_user=ubuntu ansible_ssh_private_key_file=~/terraform-key.pem
EOF
