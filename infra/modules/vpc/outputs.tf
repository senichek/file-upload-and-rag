
output "vpc_id" {
  value = aws_vpc.this.id
}

output "vpc_cidr_block" {
  value = aws_vpc.this.cidr_block
}

output "availability_zones" {
  value = var.availability_zones
}

output "internet_gateway_id" {
  value = aws_internet_gateway.this.id
}

output "public_subnet_ids" {
  value = aws_subnet.public[*].id
}

output "private_app_subnet_ids" {
  value = aws_subnet.private_app[*].id
}

output "private_db_subnet_ids" {
  value = aws_subnet.private_db[*].id
}

output "public_route_table_id" {
  value = aws_route_table.public.id
}

output "private_app_route_table_ids" {
  value = aws_route_table.private_app[*].id
}

output "private_db_route_table_ids" {
  value = aws_route_table.private_db[*].id
}

output "nat_gateway_ids" {
  value = aws_nat_gateway.this[*].id
}

output "s3_gateway_endpoint_id" {
  value = try(aws_vpc_endpoint.s3[0].id, null)
}
