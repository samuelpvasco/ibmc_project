resource "aws_s3_bucket" "ibmc_s3" {
  bucket = "${var.project_name}-frontend"

  tags = {
    Name = "ibmc-website"
  }
}

resource "aws_s3_bucket_policy" "ibmc_s3_policy" {
  bucket = aws_s3_bucket.ibmc_s3.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "cloudfront.amazonaws.com"
      }
      Action   = "s3:GetObject"
      Resource = "${aws_s3_bucket.ibmc_s3.arn}/*"
      Condition = {
        StringEquals = {
          "AWS:SourceArn" = aws_cloudfront_distribution.ibmc_s3_cf_dist.arn
        }
      }
    }]
  })
}

resource "aws_s3_bucket_public_access_block" "s3-public-access-block" {
  bucket = aws_s3_bucket.ibmc_s3.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_cloudfront_origin_access_control" "ibmc_cf_oac" {
  name                              = "${var.project_name}-access-control"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

resource "aws_cloudfront_distribution" "ibmc_s3_cf_dist" {
  origin {
    domain_name              = aws_s3_bucket.ibmc_s3.bucket_regional_domain_name
    origin_id                = aws_s3_bucket.ibmc_s3.id                            # ← usa o ID do bucket, não do OAC
    origin_access_control_id = aws_cloudfront_origin_access_control.ibmc_cf_oac.id # ← faltou linkar o OAC
  }

  enabled             = true
  default_root_object = "index.html"
  price_class         = "PriceClass_100"

  # Comportamento padrão de cache
  default_cache_behavior {
    target_origin_id       = aws_s3_bucket.ibmc_s3.id
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }
  }

  # React Router — redireciona 403/404 pro index.html
  custom_error_response {
    error_code         = 403
    response_code      = 200
    response_page_path = "/index.html"
  }

  custom_error_response {
    error_code         = 404
    response_code      = 200
    response_page_path = "/index.html"
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  # Certificado padrão do CloudFront (por enquanto, sem domínio customizado)
  viewer_certificate {
    cloudfront_default_certificate = true
  }
}