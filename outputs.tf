
output "load_balancer_dns" {
  description = "Application Load Balancer DNS Name"
  value       = aws_lb.web_alb.dns_name
}

output "load_balancer_arn" {
  description = "Application Load Balancer ARN"
  value       = aws_lb.web_alb.arn
}

output "target_group_arn" {
  description = "Target Group ARN"
  value       = aws_lb_target_group.web_tg.arn
}

output "autoscaling_group_name" {
  description = "Auto Scaling Group Name"
  value       = aws_autoscaling_group.web_asg.name
}

output "launch_template_id" {
  description = "Launch Template ID"
  value       = aws_launch_template.web_server.id
}