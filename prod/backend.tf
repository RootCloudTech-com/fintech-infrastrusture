terraform {
  required_version = ">=0.12.0"
  backend "s3" {
    key            = "prod/terraform.state"
    bucket         = "rootcloudtech-terraform-backend-bucket"
    region         = "us-east-2"
    dynamodb_table = "rootcloudtech-terraform-state-locking"
    profile        = "default"  # or your AWS CLI profile name
  }
}
