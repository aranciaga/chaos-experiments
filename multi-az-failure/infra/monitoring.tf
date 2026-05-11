resource "aws_cloudwatch_metric_alarm" "stop_condition" {
  alarm_name          = "fis-lab-stop"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "HTTPCode_Target_5XX_Count"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Sum"
  threshold           = 50
  treat_missing_data  = "notBreaching"

  dimensions = {
    LoadBalancer = aws_lb.lab.arn_suffix
  }
}