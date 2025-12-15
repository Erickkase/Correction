output "backend_lb_dns_name" {
  description = "DNS público del Application Load Balancer (Backend)"
  value       = aws_lb.alb.dns_name
}

output "backend_asg_name" {
  description = "Nombre del Auto Scaling Group (Backend)"
  value       = aws_autoscaling_group.asg.name
}

# Busca instancias EC2 que pertenezcan al ASG usando el tag Name que tú ya pones en el ASG
data "aws_instances" "backend_asg_running" {
  instance_state_names = ["running"]

  filter {
    name   = "tag:Name"
    values = ["backend-asg-instance"]
  }
}

output "backend_instance_ids" {
  description = "IDs de instancias del ASG (Backend)"
  value       = data.aws_instances.backend_asg_running.ids
}

output "backend_instance_public_ips" {
  description = "IPs públicas de instancias del ASG (Backend)"
  value       = data.aws_instances.backend_asg_running.public_ips
}

output "backend_instance_private_ips" {
  description = "IPs privadas de instancias del ASG (Backend)"
  value       = data.aws_instances.backend_asg_running.private_ips
}
