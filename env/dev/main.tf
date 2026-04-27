module "s3" {
  source = "../../modules/s3"

  bucket_name        = var.bucket_name
  cloudfront_oai_arn = module.cloudfront.oai_arn

  tags = {
    Environment = "dev"
    Project     = "s3-cloudfront"
  }
}

module "cloudfront" {
  source = "../../modules/cloudfront"

  bucket_name = module.s3.bucket_name

  tags = {
    Environment = "dev"
    Project     = "s3-cloudfront"
  }
}