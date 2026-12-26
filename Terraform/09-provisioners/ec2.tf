resource "aws_instance" "roboshop" {
  instance_type          = "t3.micro"
  ami                    = data.aws_ami.amiid.id
  vpc_security_group_ids = [aws_security_group.roboshop_sg.id]

  provisioner "local-exec"{
    command = "echo Hello World!"
  }
  connection {
    type = "ssh"
    user = "ec2-user"
    password = "DevOps321"
    host = self.public_ip
  }
#   provisioner "remote-exec"{
#     when = create
#     inline = [
#         "echo installing nginx server in the instance",
#         "sudo dnf install nginx -y",
#         "sudo systemctl start nginx",
#         "sudo systemctl enable nginx"
#     ]

#   }

provisioner "file"{
    source = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
}
provisioner "remote-exec"{
    when = create
    inline = [
        "chmod -x /tmp/bootstrap.sh",
        "sudo sh /tmp/bootstrap.sh"
    ]
}
provisioner "remote-exec"{
    when = destroy
    inline = ["sudo systemctl stop nginx"]
}


  tags = {
    Name = "roboshop-dev-monogodb-1"
  }
}
resource "aws_security_group" "roboshop_sg" {

  name        = "roboshop-dev-mongodb-sg1"
  description = "security groups for ec2 instances"
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = -1
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = -1
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "roboshop-dev-monogodb-1"
  }
  lifecycle {
    create_before_destroy = true
  }

}