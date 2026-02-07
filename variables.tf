variable "region" {
  description = "AWS region to deploy resources"
  type        = string
}

variable "key_name" {
  description = "Name of the EC2 key pair (PEM key will be generated)"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "node_env" {
  description = "Node environment for Strapi application"
  type        = string
}

variable "azs" {
  description = "Availability Zones for VPC subnets"
  type        = list(string)
}
