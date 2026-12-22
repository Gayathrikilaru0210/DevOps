variable "common_tags"{
    default = {
        Project = "roboshop"
        Environment = "dev"
        Terraform = "true"
    }
}


variable "instances"{ #instances is map now to demostrate the use of for each loop
    type = map
    default = {
        mongodb = {
            "instance_type" = "t3.micro"
            "port_no" = 27017
        },
        redis = {
             "instance_type" = "t3.micro"
            "port_no" = 6379
        }
        # ,
        # mysql = {
        #      "instance_type" = "t3.micro"
        #     "port_no" = 3306
        # },
        # rabbitmq = {
        #      "instance_type" = "t3.micro"
        #     "port_no" = 5672
        # },
        # catalog = {
        #      "instance_type" = "t3.micro"
        #     "port_no" = 8080
        # },
        # user = {
        #      "instance_type" = "t3.micro"
        #     "port_no" = 8080
        # },
        # cart = {
        #      "instance_type" = "t3.micro"
        #     "port_no" = 8080
        # },
        # shipping = {
        #      "instance_type" = "t3.micro"
        #     "port_no" = 8080
        # },
        # payment = {
        #      "instance_type" = "t3.micro"
        #     "port_no" = 8080
        # },
        # frontend = {
        #      "instance_type" = "t3.micro"
        #     "port_no" = 8080
        # }
    }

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