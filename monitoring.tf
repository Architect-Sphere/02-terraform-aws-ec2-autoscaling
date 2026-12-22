
resource "aws_cloudwatch_metric_alarm" "unhealthy_hosts" {
  alarm_name = "${var.project_name}-unhealthy-hosts"

  comparison_operator = "GreaterThanOrEqualToThreshold"

  evaluation_periods = 2
  metric_name        = "UnHealthyHostCount"
  namespace          = "AWS/ApplicationELB"
  period             = 60
  statistic          = "Maximum"
  threshold          = 1

  alarm_description = "One or more application targets are unhealthy"

  dimensions = {
    LoadBalancer = aws_lb.main.arn_suffix
    TargetGroup  = aws_lb_target_group.app.arn_suffix
  }

  treat_missing_data = "notBreaching"

  tags = {
    Name = "${var.project_name}-unhealthy-alarm"
  }
}
