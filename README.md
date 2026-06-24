<!-- BEGIN_TF_DOCS -->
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

## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |

## Providers

No providers.

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_environment"></a> [environment](#input\_environment) | Deployment environment (e.g., dev, staging, prod) | `string` | n/a | yes |
| <a name="input_owner"></a> [owner](#input\_owner) | Team or individual responsible (e.g., platform-team, devops) | `string` | n/a | yes |
| <a name="input_project"></a> [project](#input\_project) | Project name (e.g., platform, payments, data-lake) | `string` | n/a | yes |
| <a name="input_additional_tags"></a> [additional\_tags](#input\_additional\_tags) | Any extra tags to merge in | `map(string)` | `{}` | no |
| <a name="input_backup"></a> [backup](#input\_backup) | Whether this resource should be backed up (true/false) | `string` | `"true"` | no |
| <a name="input_business_unit"></a> [business\_unit](#input\_business\_unit) | Business unit (e.g., engineering, finance, marketing) | `string` | `""` | no |
| <a name="input_cluster_name"></a> [cluster\_name](#input\_cluster\_name) | EKS cluster name if applicable | `string` | `""` | no |
| <a name="input_compliance"></a> [compliance](#input\_compliance) | Compliance frameworks (e.g., pci-dss, hipaa, sox, gdpr) | `string` | `""` | no |
| <a name="input_cost_centre"></a> [cost\_centre](#input\_cost\_centre) | Cost centre for billing allocation | `string` | `""` | no |
| <a name="input_criticality"></a> [criticality](#input\_criticality) | How critical the resource is (low, medium, high, critical) | `string` | `"medium"` | no |
| <a name="input_data_classification"></a> [data\_classification](#input\_data\_classification) | Data sensitivity (e.g., public, internal, confidential, restricted) | `string` | `"internal"` | no |
| <a name="input_managed_by"></a> [managed\_by](#input\_managed\_by) | Tool managing this resource (e.g., terraform, pulumi, manual) | `string` | `"terraform"` | no |
| <a name="input_provisioned_by"></a> [provisioned\_by](#input\_provisioned\_by) | Pipeline or user that provisioned (e.g., github-actions, gitlab-ci) | `string` | `""` | no |
| <a name="input_region"></a> [region](#input\_region) | AWS region (e.g., eu-west-1) | `string` | `""` | no |
| <a name="input_repository"></a> [repository](#input\_repository) | Source repository URL | `string` | `""` | no |
| <a name="input_service"></a> [service](#input\_service) | Service name this resource belongs to (e.g., api, frontend, worker) | `string` | `""` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_asg_tags"></a> [asg\_tags](#output\_asg\_tags) | Tags formatted for Auto Scaling Groups (list of maps with propagate\_at\_launch) |
| <a name="output_required_tags"></a> [required\_tags](#output\_required\_tags) | Only the required/mandatory tags |
| <a name="output_tags"></a> [tags](#output\_tags) | Complete map of all tags to apply to resources |
<!-- END_TF_DOCS -->