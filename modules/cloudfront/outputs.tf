output "oai_arn" {
  value = aws_cloudfront_origin_access_identity.this.iam_arn
}

output "cloudfront_domain" {
  value = aws_cloudfront_distribution.this.domain_name
}