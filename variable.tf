variable "instance_type" {
  description = "ec2_instances"
  type        = string
}

variable "vpc_cidr" {
  description = "AWS Vpc cidr block"
  type        = string
}

variable "aws_region" {
  description = "region_for_instances"
  type        = string
}

variable "environment" {
  description = "dev"
  type        = string
}

variable "ami" {
  description = "ec2_instances"
  type        = string
}

variable "project_name" {
  description = "AWS project name"
  type        = string
}