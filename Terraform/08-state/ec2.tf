resource "aws_instance" "roboshop_web" {
  # count = length(var.instances)#function
  # instance_type = var.environment=="dev"? "t3.micro":"t3.medium"
  for_each = var.instances
  instance_type = each.value.instance_type
  ami = data.aws_ami.devopspractice.id
  vpc_security_group_ids = [
    aws_security_group.roboshop_common_sg.id,#(securitgroup.id)
    aws_security_group.roboshop_sg[each.key].id #count.index(index is a special variable)
    ]
  tags = merge ( #function merge overrides the common keys with latest value /or add new key
  
      var.common_tags,
    {
      Name = "${var.project}-${var.environment}-${each.key}"
  
    }
  )
     
}

resource "aws_security_group" "roboshop_sg" {
  # count = length(var.instances) #function
  # name        = "${var.project}-${var.environment}-${var.instances[count.index]}" # replacing var.instances[count.index] with each.key because now we are using the map and each is special valriable interpolation
  for_each = var.instances
  name        = "${var.project}-${var.environment}-${each.key}"
  description = "Allow TLS inbound traffic and all outbound traffic"

  dynamic "ingress" {
    for_each = var.ingress_rules
    content { 
      from_port        = ingress.value.port
      to_port          = ingress.value.port
      protocol         = "tcp"
      cidr_blocks      = ingress.value.cidr_block
    }
     
  }
  egress {
      from_port        = each.value.port_no
      to_port          = each.value.port_no
      protocol         = "tcp"
      cidr_blocks      = ["0.0.0.0/0"]
  
    }  
  tags = merge ( #function merge overrides the common keys with latest value /or add new key
  
      var.common_tags, {
    Name = "${var.project}-${var.environment}-${each.key}"
  }
  )
  lifecycle {
    create_before_destroy = true
    }
}
resource "aws_security_group" "roboshop_common_sg" {
  name        = "${var.project}-${var.environment}-common"
  description = "Allow TLS inbound traffic and all outbound traffic"

  dynamic "ingress" {
    for_each = var.ingress_rules
    content { 
      from_port        = ingress.value.port
      to_port          = ingress.value.port
      protocol         = "tcp"
      cidr_blocks      = ingress.value.cidr_block
    }
     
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
    Name = "${var.project}-${var.environment}-common"
  }
  )
#   using lifecycle to control the sg deletion before creating and assigning to the instance
    lifecycle {
    create_before_destroy = true
    }
}


