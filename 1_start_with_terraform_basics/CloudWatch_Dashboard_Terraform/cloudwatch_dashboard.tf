locals {
  ec2_dashboard_widgets = [
    {
      type   = "metric"
      x      = 0
      y      = 0
      width  = 12
      height = 6
      properties = {
        metrics = [
          ["AWS/EC2", "CPUUtilization", "InstanceId", var.instance_id],
        ]
        view    = "timeSeries"
        stacked = false
        region  = var.aws_region
        title   = "CPU Utilization"
        period  = 300
        stat    = "Average"
      }
    },
    {
      type   = "metric"
      x      = 0
      y      = 6
      width  = 12
      height = 6
      properties = {
        metrics = [
          ["AWS/EC2", "NetworkIn", "InstanceId", var.instance_id, { stat = "Sum", label = "Network In" }],
          [".", "NetworkOut", ".", ".", { stat = "Sum", label = "Network Out" }],
        ]
        view    = "timeSeries"
        stacked = false
        region  = var.aws_region
        title   = "Network Traffic"
        period  = 300
      }
    },
    {
      type   = "metric"
      x      = 0
      y      = 12
      width  = 6
      height = 6
      properties = {
        metrics = [
          ["AWS/EC2", "DiskReadBytes", "InstanceId", var.instance_id, { stat = "Sum", label = "Disk Read" }],
          [".", "DiskWriteBytes", ".", ".", { stat = "Sum", label = "Disk Write" }],
        ]
        view    = "timeSeries"
        stacked = false
        region  = var.aws_region
        title   = "Disk I/O"
        period  = 300
      }
    },
    {
      type   = "metric"
      x      = 6
      y      = 12
      width  = 6
      height = 6
      properties = {
        metrics = [
          ["AWS/EC2", "CPUCreditBalance", "InstanceId", var.instance_id],
          [".", "CPUCreditUsage", ".", "."],
        ]
        view    = "timeSeries"
        stacked = false
        region  = var.aws_region
        title   = "CPU Credits (t2.micro)"
        period  = 300
        stat    = "Average"
      }
    },
    {
      type   = "metric"
      x      = 0
      y      = 18
      width  = 12
      height = 6
      properties = {
        metrics = [
          ["AWS/EC2", "StatusCheckFailed", "InstanceId", var.instance_id, { label = "Any Status Check Failed" }],
          [".", "StatusCheckFailed_Instance", ".", ".", { label = "Instance Status Check Failed" }],
          [".", "StatusCheckFailed_System", ".", ".", { label = "System Status Check Failed" }],
        ]
        view    = "timeSeries"
        stacked = false
        region  = var.aws_region
        title   = "Status Checks"
        period  = 300
        stat    = "Sum"
      }
    },
  ]
}

resource "aws_cloudwatch_dashboard" "ec2_instance" {
  dashboard_name = var.dashboard_name
  dashboard_body = jsonencode({
    widgets = local.ec2_dashboard_widgets
  })
}
