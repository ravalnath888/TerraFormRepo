
provider "aws" {
    region = var.region
    access_key = var.access_key
    secret_key =var.secret_key
}

resource "aws_instance" "rahul_ec2" {
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = "rahulkb"
  vpc_security_group_ids = [var.security_group_id]

  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get upgrade -y

              apt-get install -y git python3 python3-pip curl

              curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
              apt-get install -y nodejs

              cd /home/ubuntu
              git clone https://github.com/ravalnath888/Flask.git

              cd Flask/BackEnd || exit 1
              pip3 install -r requirements.txt
              nohup python3 app.py > flask.log 2>&1 &

              cd Flask/UI || exit 1
              npm install
              nohup npm start > ui.log 2>&1 &
              EOF

  tags = {
    Name = "Terraform-Ubuntu-EC2"
  }
}