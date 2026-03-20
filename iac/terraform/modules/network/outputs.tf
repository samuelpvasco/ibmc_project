output "vpc_id" {
  value = aws_vpc.ibmc_vpc.id
}

output "subnet_public_1_id" {
  value = aws_subnet.ibmc_sub1.id
}

output "subnet_public_2_id" {
  value = aws_subnet.ibmc_sub2.id
}