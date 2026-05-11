output "alb_dns" {
  description = "DNS to access the ALB for making requests"
  value       = "http://${aws_lb.lab.dns_name}"
}

output "fis_experiment_id" {
  description = "ID of the FIS experiment template"
  value       = aws_fis_experiment_template.az_failure.id
}

output "cloudwatch_dashboard_url" {
  description = "CloudWatch dashboard URL"
  value       = "https://${var.region}.console.aws.amazon.com/cloudwatch/home?region=${var.region}#dashboards"
}
