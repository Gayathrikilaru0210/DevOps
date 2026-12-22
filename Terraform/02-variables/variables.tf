variable  "ami_id" {
    type = string
    # default = "ami-0055977a6e828a4f4"
    description = "AMI id of the instance"
}

variable "instance_type" {
    type = string
    # default = "t3.micro"
    description = "Instance type of EC2"

    validation {
        condition = contains(["t3.small","t3.medium", "t3.large","t3.micro"],var.instance_type)
        error_message = "instance type should be any one of t3.small,t3.medium,t3.large,t3.micro"
    }
}

variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
    description = "CIDR for security group"
}

variable "ec2_tags"{
    type = map
    default = {
    Name = "robo-mongodb"
    Terrafrom = "true"
    Project = "robo"
    Component = "monogodb"
    }

}
variable "from_port"{
    type = number
    # default = 0
    description = "from port"
}