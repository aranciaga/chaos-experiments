resource "aws_fis_experiment_template" "az_failure" {
  description = "Simulate AZ failure by terminating all instances in AZ A"
  role_arn    = aws_iam_role.fis.arn

  target {
    name           = "ec2-az-a"
    resource_type  = "aws:ec2:instance"
    selection_mode = "ALL"

    resource_tag {
      key   = "Name"
      value = "fis-lab-instance"
    }

    filter {
      path   = "Placement.AvailabilityZone"
      values = ["${var.region}a"]
    }
  }

  action {
    name      = "terminate-az-a"
    action_id = "aws:ec2:terminate-instances"

    target {
      key   = "Instances"
      value = "ec2-az-a"
    }
  }

  stop_condition {
    source = "aws:cloudwatch:alarm"
    value  = aws_cloudwatch_metric_alarm.stop_condition.arn
  }

  tags = { Name = "fis-lab-az-failure" }
}
