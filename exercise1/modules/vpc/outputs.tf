output "vpc_id" {
  value       = aws_vpc.main.id
  description = "id if the created VPC"
}

output "public_subet_ids" {
  value       = [for i in aws_subnet.public : i.id]
  description = "List of public subnet ids"
}

output "private_subnet_ids" {
  value       = [for i in aws_subnet.private : i.id]
  description = "List of private subnet ids"
}
