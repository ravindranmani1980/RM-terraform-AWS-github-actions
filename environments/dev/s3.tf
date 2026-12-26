resource "aws_s3_bucket" "ravindran-aws-demo" {
  bucket_prefix = "ravindran-aws-demo-"
  force_destroy = true

  depends_on = [
    aws_vpc.Ravindran-Terraform-Demo
  ]
  tags = {
    Name = "ravindran-aws-demo-S3"
  }
}