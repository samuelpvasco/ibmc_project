output "cloudfront_domain_name" {
  value = aws_cloudfront_distribution.ibmc_s3_cf_dist.domain_name
}

output "cloudfront_distribution_id" {
  value = aws_cloudfront_distribution.ibmc_s3_cf_dist.id
}

output "bucket_name" {
  value = aws_s3_bucket.ibmc_s3.bucket
}