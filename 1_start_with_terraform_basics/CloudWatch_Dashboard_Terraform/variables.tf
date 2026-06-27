variable "aws_region" {
  type        = string
  description = "AWS region where the EC2 instance runs"
  default     = "us-east-1"
}

variable "instance_id" {
  type        = string
  description = "EC2 instance ID to monitor (terraform-my-first-instance)"
  default     = "i-0d0235b085d6e2d17"
}

variable "dashboard_name" {
  type        = string
  description = "Name of the CloudWatch dashboard"
  default     = "terraform-my-first-instance-dashboard-tf"
}
