
locals {
  environment = "dev"
  name        = "file-upload-and-rag-dev"
  vpc_cidr    = "10.10.0.0/16"

  nat_gateway_mode = "none"

  enable_s3_gateway_endpoint = true

  public_subnet_cidrs = [
    "10.10.1.0/24",
    "10.10.2.0/24"
  ]

  private_app_subnet_cidrs = [
    "10.10.11.0/24",
    "10.10.12.0/24"
  ]

  private_db_subnet_cidrs = [
    "10.10.21.0/24",
    "10.10.22.0/24"
  ]
}
