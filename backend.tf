terraform {
  backend "s3" {
    bucket         = "my-terraform-strapi-state-buckets"
    key            = "terraform-private-ec2/terraform.tfstate"
    region         = "us-east-1"
    #dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
