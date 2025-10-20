terraform {
  required_version = ">=0.12.0"
  backend "s3" {
    key            = "prod/terraform.state"
    bucket         = "roootcloudtech-terraform-backend-bucket"
    region         = "us-west-2"
    dynamodb_table = "roootcloudtech-terraform-state-locking"
    profile        = "default" # or your AWS CLI profile name
  }
}
