variable aws_region {
    description = ""
    type = string
    default = "eu-north-1"
}

variable vpc_cidr {
    description = "ip block for the VPC"
    type = string
    default = "10.0.0.0/16"
}

variable public_subnet_cidr {
    description = "ip block for the public subnet"
    type = string
    default = "10.0.1.0/24"
}

variable private_subnet_cidr {
    description = "ip block for the private subnet"
    type = string
    default = "10.0.2.0/24"
}

variable instance_type {
    description = "EC2 instance type"
    type = string
    default = "t3.micro"
}

variable project_name {
    description = "project name for tagging resources"
    type = string
    default = "nginx-lb-infrastructure"
}

variable availability_zone {
    description = "availability zone for the instances"
    type = string
    default = "eu-north-1a"
}

variable "public_key" {
  description = "SSH public key content"
  type = string
}