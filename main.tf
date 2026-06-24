locals {
  # Required tags (always present)
  required_tags = {
    Project            = var.project
    Environment        = var.environment
    Owner              = var.owner
    ManagedBy          = var.managed_by
    DataClassification = var.data_classification
    Criticality        = var.criticality
    Backup             = var.backup
  }

  # Optional tags (only added if non-empty)
  optional_tags = { for k, v in {
    CostCentre    = var.cost_centre
    BusinessUnit  = var.business_unit
    Service       = var.service
    Region        = var.region
    ClusterName   = var.cluster_name
    Compliance    = var.compliance
    ProvisionedBy = var.provisioned_by
    Repository    = var.repository
  } : k => v if v != "" }

  # Final merged tags
  tags = merge(local.required_tags, local.optional_tags, var.additional_tags)
}
