output "dashboard_name" {
  description = "CloudWatch dashboard name"
  value       = aws_cloudwatch_dashboard.ec2_instance.dashboard_name
}

output "dashboard_url" {
  description = "Link to open the dashboard in the AWS Console"
  value       = "https://${var.aws_region}.console.aws.amazon.com/cloudwatch/home?region=${var.aws_region}#dashboards:name=${aws_cloudwatch_dashboard.ec2_instance.dashboard_name}"
}

output "monitored_instance_id" {
  description = "EC2 instance being monitored"
  value       = var.instance_id
}
