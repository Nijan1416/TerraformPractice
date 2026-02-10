variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
    type        = string
}

variable "public_subnets" {
  type = map(string)
  description = "Map of subnet names to their CIDR blocks"
}

variable "env_name" {
  description = "The name of the environment"
  type        = string
}
