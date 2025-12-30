variable "project_name" {
  description = "our AWS project name"
  type        = string
}

variable "vpc_cidr" {
  description = "AWS Vpc cidr block"
  type        = string
}

variable "public_subnet_az1_cidr" {
  description = "PS1 cidr block"
  type        = string

}

variable "public_subnet_az2_cidr" {
  description = "PS2 cidr block"
  type        = string

}

variable "environment" {
  description = "AWS Environment"
  type        = string
}

####

variable "aws_region" {
  description = "region for our deployment"
  type        = string

}

variable "private_subnet_az1_cidr" {
  description = "PS2 cidr block"
  type        = string

}

variable "private_subnet_az2_cidr" {
  description = "AWS Environment"
  type        = string
}

variable "data_subnet_az1_cidr" {
  description = "PS2 cidr block"
  type        = string

}

variable "data_subnet_az2_cidr" {
  description = "AWS Environment"
  type        = string
}

# private_route_az1_cidr ######

variable "private_route_az1_cidr" {
  description = "both private & data subnet AZ1"
  type        = string
}

variable "private_route_az2_cidr" {
  description = "both private & data subnet AZ2"
  type        = string

}

variable "public_route_cidr" {
  description = "public subnet az1 and 2"
  type        = string
}
