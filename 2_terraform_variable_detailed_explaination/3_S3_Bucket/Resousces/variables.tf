variable "AWS_ACCESS_KEY" {}

variable "AWS_SECRET_KEY" {}

variable "AWS_REGION" {
  type        = string
  description = "AWS region for the S3 bucket"
  default     = "us-east-2"
}

variable "bucket_name" {
  type        = string
  description = "Globally unique S3 bucket name"
}

variable "environment" {
  type        = string
  description = "Environment tag (e.g. dev, staging, prod)"
  default     = "dev"
}

variable "project" {
  type        = string
  description = "Project name tag"
  default     = "terraform-learning"
}

variable "force_destroy" {
  type        = bool
  description = "Allow Terraform to delete the bucket even if it contains objects"
  default     = true
}

variable "enable_versioning" {
  type        = bool
  description = "Enable S3 bucket versioning"
  default     = false
}
