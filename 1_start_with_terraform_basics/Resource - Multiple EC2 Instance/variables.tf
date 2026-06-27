variable "AWS_ACCESS_KEY" {}

variable "AWS_SECRET_KEY" {}

variable "AWS_REGION" {
  default = "us-east-2"
}

variable "ami" {
  type        = string
  description = "AMI ID for the EC2 instances (must match aws_region)"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t2.micro"
}

variable "instance_count" {
  type        = number
  description = "Number of EC2 instances to create"
  default     = 3
}

variable "instance_name_prefix" {
  type        = string
  description = "Prefix for the Name tag; instances are named prefix-0, prefix-1, etc."
  default     = "demoinstnce"
}
