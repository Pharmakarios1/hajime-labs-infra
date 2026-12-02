terraform {
  backend "s3" {
    bucket = "hajime-lab-bucket"
    key = "hajime-lab-infra/terraform.tfstate"
    region = "us-east-1"
    encrypt = true
    use_lockfile = true
  }
}