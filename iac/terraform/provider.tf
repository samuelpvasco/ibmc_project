provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      Project   = "IBMC"
      ManagedBy = "terraform"
    }
  }
}