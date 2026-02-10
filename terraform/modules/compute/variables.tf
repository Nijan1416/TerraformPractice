variable "env_name" {
  description = "The name of the environment"
  type        = string
}

variable "ami_id" {
  description = "The AMI ID to use for the instance"
  type        = string
}

variable "instance_type" {
  description = "The instance type to use for the instance"
  type        = string
  
}

variable "vpc_id" {
  description = "The ID of the VPC to launch the instance in"
  type        = string
}

variable "subnet_id" {
  description = "The ID of the subnet to launch the instance in"
  type        = string
  
}
