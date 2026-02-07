output "alb_sg_id" {
  description = "Security group ID for the ALB"
  value       = aws_security_group.alb_sg.id
}

output "alb_arn" {
  description = "ALB ARN"
  value       = aws_lb.this.arn
}

output "tg_arn" {
  description = "Target Group ARN"
  value       = aws_lb_target_group.tg.arn
}

output "listener_arn" {
  description = "Listener ARN"
  value       = aws_lb_listener.listener.arn
}
