# Backend will be configured after creating S3 and DynamoDB
terraform {
  backend "s3" {
    bucket         = "it-solar-devops-state"
    key            = "terraform.tfstate"
    region         = "eu-central-1"
    dynamodb_table = "it-solar-devops-locks"
    encrypt        = true
  }
}
