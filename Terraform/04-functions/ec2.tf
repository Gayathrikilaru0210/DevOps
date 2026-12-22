resource "aws_instance" "roboshop_web" {
  count = length(var.instances)#function
  # instance_type = var.environment=="dev"? "t3.micro":"t3.medium"
  instance_type = var.instance_type
  ami = var.ami_id
  vpc_security_group_ids = [
    aws_security_group.roboshop_common_sg.id,#(securitgroup.id)
    aws_security_group.roboshop_sg[count.index].id #count.index(index is a special variable)
    ]
  tags = merge ( #function merge overrides the common keys with latest value /or add new key
  
      var.common_tags,
    {
      Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
  
    }
  )
     
}

resource "aws_security_group" "roboshop_sg" {
  count = length(var.instances) #function
  name        = "${var.project}-${var.environment}-${var.instances[count.index]}"#interpolation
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
  tags = merge ( #function merge overrides the common keys with latest value /or add new key
  
      var.common_tags, {
    Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
  }
  )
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
  tags = merge ( #function merge overrides the common keys with latest value /or add new key
  
      var.common_tags,
      {
    Name = "${var.project}-${var.environment}-common}"
  }
  )
}


