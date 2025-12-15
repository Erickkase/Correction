# -----------------------
# Evidencias principales
# -----------------------

output "frontend_lb_dns_name" {
  description = "DNS público del Application Load Balancer (Frontend)"
  value       = aws_lb.alb.dns_name
}

output "frontend_asg_name" {
  description = "Nombre del Auto Scaling Group (Frontend)"
  value       = aws_autoscaling_group.asg.name
}

# -----------------------
# Evidencias extra (infra)
# -----------------------

output "vpc_id" {
  description = "ID de la VPC creada para el Frontend"
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "IDs de las subnets públicas donde corre el ASG/ALB"
  value       = aws_subnet.public[*].id
}

# -----------------------
# Evidencia de instancias (sin for_each)
# Usa un data source que devuelve ids, public_ips y private_ips directamente
# -----------------------

data "aws_instances" "frontend_asg_running" {
  instance_tags = {
    Name = "frontend-asg-instance"
  }

  instance_state_names = ["running"]

  depends_on = [aws_autoscaling_group.asg]
}

output "frontend_instance_ids" {
  description = "IDs de instancias EC2 en estado running (Frontend)"
  value       = data.aws_instances.frontend_asg_running.ids
}

output "frontend_instance_public_ips" {
  description = "IPs públicas de las instancias running (Frontend) (puede ser lista vacía si no hay public IP)"
  value       = data.aws_instances.frontend_asg_running.public_ips
}

output "frontend_instance_private_ips" {
  description = "IPs privadas de las instancias running (Frontend)"
  value       = data.aws_instances.frontend_asg_running.private_ips
}
