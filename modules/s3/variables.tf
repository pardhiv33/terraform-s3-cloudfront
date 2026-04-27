variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

variable "tags" {
  description = "Tags for S3 bucket"
  type        = map(string)
  default     = {}
}
variable "cloudfront_oai_arn" {
  description = "CloudFront OAI ARN"
  type        = string
}