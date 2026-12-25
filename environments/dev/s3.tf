resource "aws_s3_bucket" "ravindran-aws-demo" {
  bucket_prefix = "ravindran-aws-demo-"
  force_destroy = true

  depends_on = [
    aws_vpc.Ravindran-Terraform-Demo
  ]
}
resource "aws_s3_bucket_acl" "ravindran-aws-demo" {
  bucket = aws_s3_bucket.ravindran-aws-demo.id
  acl    = "private"
}