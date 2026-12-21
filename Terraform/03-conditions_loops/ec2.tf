resource "aws_instance" "roboshop_web" {
  count = length(var.instances)
  # instance_type = var.environment=="dev"? "t3.micro":"t3.medium"
  instance_type = var.instance_type
  ami = "ami-0055977a6e828a4f4"
  vpc_security_group_ids = [
    aws_security_group.roboshop_common_sg.id,
    aws_security_group.roboshop_sg[count.index].id
    ]
  tags = {
      Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
  }
}

resource "aws_security_group" "roboshop_sg" {
  count = length(var.instances)
  name        = "${var.project}-${var.environment}-${var.instances[count.index]}"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
      from_port        = 0
      to_port          = 0
      protocol         = "-1"
      cidr_blocks      = ["0.0.0.0/0"]
  
    }
  egress {
      from_port        = 0
      to_port          = 0
      protocol         = "-1"
      cidr_blocks      = ["0.0.0.0/0"]
  
    }  
  tags = {
    Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
  }
}
resource "aws_security_group" "roboshop_common_sg" {
  name        = "${var.project}-${var.environment}-common"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
      from_port        = 0
      to_port          = 0
      protocol         = "-1"
      cidr_blocks      = ["0.0.0.0/0"]
  
    }
  egress {
      from_port        = 0
      to_port          = 0
      protocol         = "-1"
      cidr_blocks      = ["0.0.0.0/0"]
  
    }  
  tags = {
    Name = "${var.project}-${var.environment}-common}"
  }
}



