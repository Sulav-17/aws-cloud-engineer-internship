data "aws_sns_topic" "alerts" {
  name = "training-alerts"
}

resource "aws_cloudwatch_dashboard" "capstone" {
  dashboard_name = "propertylite-capstone-dashboard"

  dashboard_body = jsonencode({
    widgets = [{
      type = "metric"
      properties = {
        metrics = [
          ["AWS/ECS", "CPUUtilization",
            "ServiceName", aws_ecs_service.blue.name,
            "ClusterName", aws_ecs_cluster.capstone.name
          ]
        ]
        region = "us-east-1"
        period = 60
        stat   = "Average"
        title  = "PropertyLite CPU Utilization"
      }
    }]
  })
}

resource "aws_cloudwatch_metric_alarm" "high_cpu_blue" {
  alarm_name          = "capstone-blue-high-cpu"
  namespace           = "AWS/ECS"
  metric_name         = "CPUUtilization"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  period              = 60
  statistic           = "Average"
  threshold           = 70

  dimensions = {
    ClusterName = aws_ecs_cluster.capstone.name
    ServiceName = aws_ecs_service.blue.name
  }

  alarm_actions = [data.aws_sns_topic.alerts.arn]
}