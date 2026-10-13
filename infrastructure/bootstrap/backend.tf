terraform {
  backend "s3" {
    bucket       = "portafuse-tfstate-876128525966-ap-south-1"
    key          = "bootstrap/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}