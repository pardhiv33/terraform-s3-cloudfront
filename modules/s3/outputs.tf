output "bucket_name" {
  description = "S3 bucket name"
  value       = aws_s3_bucket.this.bucket
}

output "bucket_arn" {
  description = "S3 bucket ARN"
  value       = aws_s3_bucket.this.arn
}

output "website_endpoint" {
  description = "S3 website endpoint"
  value       = aws_s3_bucket_website_configuration.this.website_endpoint
}
output "oai_arn" {
  value = aws_cloudfront_origin_access_identity.this.iam_arn
}

output "cloudfront_domain" {
  value = aws_cloudfront_distribution.this.domain_name
}