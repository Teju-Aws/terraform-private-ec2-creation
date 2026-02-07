variable "vpc_id" {
  description = "VPC ID where the Application Load Balancer is created"
  type        = string
}

variable "public_subnets" {
  description = "List of public subnet IDs for the ALB"
  type        = list(string)
}
