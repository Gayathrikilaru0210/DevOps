resource "aws_instance" "robo-mongodb" {
   
    ami = var.ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.robo-monogodb.id]


    tags = var.ec2_tags
}

resource "aws_security_group" "robo-monogodb" {
    name = "monogodb"
    description = "Allow TLS inbound traffic and all outbound traffic"

    ingress {
        from_port = var.from_port
        to_port = 0
        protocol = "-1"
        cidr_blocks = var.cidr
    }
    egress {
        from_port = var.from_port
        to_port = 0
        protocol = "-1"
        cidr_blocks = var.cidr

    }

}