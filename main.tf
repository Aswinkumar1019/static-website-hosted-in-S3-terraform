resource "aws_s3_bucket" "test-bucket" {
    bucket = var.s3bucket_name[0]
      
}
resource "aws_s3_bucket_public_access_block" "website" {
  bucket = aws_s3_bucket.test-bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.test-bucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

resource "aws_s3_bucket_policy" "authorization_for_cloudfront" {
  depends_on = [ aws_s3_bucket_public_access_block.website ]
  bucket = aws_s3_bucket.test-bucket.id
  policy = jsonencode({
   "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "Statement1",
      "Effect": "Allow",
      "Principal" = "*"
      "Action": [
        "s3:GetObject"
      ],
      "Resource": "${aws_s3_bucket.test-bucket.arn}/*"
    }
  ]
})
}

resource "aws_s3_object" "test-object" {
  for_each = fileset("${path.module}/www","**/*")
  bucket = aws_s3_bucket.test-bucket.id
  key = each.value
  source = "${path.module}/www/${each.value}"  
  etag = filemd5("${path.module}/www/${each.value}")
   content_type = lookup({
    "html" = "text/html",
    "css"  = "text/css",
    "js"   = "application/javascript",
    "json" = "application/json",
    "png"  = "image/png",
    "jpg"  = "image/jpeg",
    "jpeg" = "image/jpeg",
    "gif"  = "image/gif",
    "svg"  = "image/svg+xml",
    "ico"  = "image/x-icon",
    "txt"  = "text/plain"
  }, split(".", each.value)[length(split(".", each.value)) - 1], "application/octet-stream")
  
}

output "website_url" {
  value = aws_s3_bucket_website_configuration.website.website_endpoint
}