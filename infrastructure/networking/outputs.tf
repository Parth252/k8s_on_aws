output "vpc_id" {
  description = "ID of the cluster VPC."
  value       = aws_vpc.cluster.id
}

output "public_subnet_ids" {
  description = "IDs of the three public subnets, ordered by Availability Zone."
  value       = aws_subnet.public[*].id
}

output "node_security_group_id" {
  description = "Security group shared by all cluster nodes."
  value       = aws_security_group.nodes.id
}

output "k8s_api_lb_sg_id" {
  description = "Security group for the Kubernetes API server load balancer."
  value       = aws_security_group.k8s-api-lb-sg.id
}

output "k8s_api_node_sg_id" {
  description = "Security group for Kubernetes API nodes."
  value       = aws_security_group.k8s-api-node-sg.id
}