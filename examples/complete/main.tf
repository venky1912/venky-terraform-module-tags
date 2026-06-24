module "tags" {
  source = "../../"

  project     = "payment-platform"
  environment = "prod"
  owner       = "platform-team"
  managed_by  = "terraform"

  cost_centre         = "CC-1234"
  business_unit       = "engineering"
  service             = "api"
  region              = "eu-west-1"
  cluster_name        = "payment-prod"
  data_classification = "confidential"
  criticality         = "critical"
  backup              = "true"
  compliance          = "pci-dss"
  provisioned_by      = "github-actions"
  repository          = "https://github.com/venky1912/payment-platform-infra"

  additional_tags = {
    CostAllocationTag = "payments"
  }
}

# Example: using the tags output in a resource
# resource "aws_vpc" "this" {
#   cidr_block = "10.0.0.0/16"
#   tags       = module.tags.tags
# }
