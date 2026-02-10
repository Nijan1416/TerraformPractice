output "vpc_id" {
  value = aws_vpc.tf_vpc.id
  description = "The ID of the VPC created in the network module"
  
}

output "public_subnet_ids" {
  value = aws_subnet.tf_pubsn
  description = "List of public subnet IDs created in the network module"
}
