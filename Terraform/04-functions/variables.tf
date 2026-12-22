variable "common_tags"{
    default = {
        Project = "roboshop"
        Environment = "dev"
        Terraform = "true"
    }
}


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
variable "ami_id"{
    type = string
    default = "ami-0055977a6e828a4f4"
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

# variable "zone_id" {
#     default = "Z*1******************"
# }

# variable "domain_name" {
#     default = "d****.store"
# }