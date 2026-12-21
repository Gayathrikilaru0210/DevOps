variable "instances"{
    type=list
    default = ["mongodb","redis","mysql","rabbitmq"]
}
variable "environment"{
    type = string
    default="dev"
}
variable "project"{
    type = string
    default = "roboshop"
}

variable "instance_type"{
    type = string
    default = "t3.micro"
    description = "instance type of ec2"

    validation {
      condition = contains(["t3.micro","t3.medium","t3.large"],var.instance_type)
      error_message = "instance type must be one of t3.micro,t3.medium"
    }
}