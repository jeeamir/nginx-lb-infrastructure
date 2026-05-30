output "lb_public_ip" {
    description = "Public IP address of the load balancer instance"
    value = aws_instance.lb.public_ip
}

output "backend1_private_ip" {
    description = "Private IP address of the first backend instance"
    value = aws_instance.backend1.private_ip
}

output "backend2_private_ip" {
    description = "Private IP address of the second backend instance"
    value = aws_instance.backend2.private_ip
}