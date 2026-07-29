
variable "aws_region" {
  description = "The AWS region to deploy resources"
  type        = string
}

variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "environment" {
  description = "The environment for the deployment"
  type        = string
}

variable "instance_type" {
  description = "The type of EC2 instance to use"
  type        = string
}

variable "allowed_http_cidr_block" {
  description = "The CIDR block to allow HTTP access"
  type        = list(string)

}


variable "min_size" {
  description = "The main size for the Ec2 instance"
  type        = number
}

variable "max_size" {
  description = "The max size for the Ec2 instance"
  type        = number
}

variable "desired_capacity" {
  description = "The desired capacity for the Ec2 instance"
  type        = number
}