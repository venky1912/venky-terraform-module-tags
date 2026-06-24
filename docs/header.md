# venky-terraform-module-tags

Terraform module for consistent, enforced tagging across all infrastructure resources.

## Features

- Enforced required tags (Project, Environment, Owner, ManagedBy, etc.)
- Optional business tags (CostCentre, BusinessUnit, Service)
- Operational tags (Region, ClusterName, Criticality, Backup)
- Compliance/governance tags (Compliance, ProvisionedBy, Repository)
- Input validation on Environment, DataClassification, Criticality
- ASG-compatible tag format output
- Merge additional custom tags

## Usage

```hcl
module "tags" {
  source = "git::https://github.com/venky1912/venky-terraform-module-tags.git?ref=v0.1.0"

  project     = "my-platform"
  environment = "prod"
  owner       = "platform-team"

  cost_centre   = "CC-5678"
  business_unit = "engineering"
  service       = "eks"
  region        = "eu-west-1"
  cluster_name  = "my-platform-prod"
  criticality   = "high"
  compliance    = "gdpr"
  repository    = "https://github.com/myorg/my-platform-infra"
}

# Use in any resource
module "vpc" {
  source = "git::https://github.com/venky1912/venky-terraform-module-vpc.git?ref=v0.1.2"
  # ...
  tags = module.tags.tags
}
```
