variable "vpc_id" {
  description = "VPC ID where EC2 will be created"
  type        = string
}

variable "private_subnet" {
  description = "Private subnet ID for EC2 instance"
  type        = string
}

variable "alb_sg_id" {
  description = "Security group ID of the Application Load Balancer"
  type        = string
}

variable "tg_arn" {
  description = "Target Group ARN for ALB attachment"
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

variable "key_name" {
  description = "EC2 key pair name (PEM key)"
  type        = string
}

variable "iam_profile" {
  description = "IAM instance profile name attached to EC2"
  type        = string
}

variable "node_env" {
  description = "Node environment for Strapi"
  type        = string
}
