resource "aws_s3_bucket" "mlflow_artifacts" {
  bucket = "mlops-demo-artifacts-bucket-12346" # must be globally unique

  tags = {
    Name        = "mlflow-artifacts"
    Environment = "dev"
  }
}

# 👇 remove or comment out this block
# resource "aws_s3_bucket_acl" "private_acl" {
#   bucket = aws_s3_bucket.mlflow_artifacts.id
#   acl    = "private"
# }

output "bucket_name" {
  value = aws_s3_bucket.mlflow_artifacts.bucket
}
