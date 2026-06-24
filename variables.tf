################################################################################
# Required Tags
################################################################################

variable "project" {
  description = "Project name (e.g., platform, payments, data-lake)"
  type        = string
}

variable "environment" {
  description = "Deployment environment (e.g., dev, staging, prod)"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod", "sandbox", "shared"], var.environment)
    error_message = "environment must be one of: dev, staging, prod, sandbox, shared"
  }
}

variable "owner" {
  description = "Team or individual responsible (e.g., platform-team, devops)"
  type        = string
}

variable "managed_by" {
  description = "Tool managing this resource (e.g., terraform, pulumi, manual)"
  type        = string
  default     = "terraform"
}

################################################################################
# Business Tags
################################################################################

variable "cost_centre" {
  description = "Cost centre for billing allocation"
  type        = string
  default     = ""
}

variable "business_unit" {
  description = "Business unit (e.g., engineering, finance, marketing)"
  type        = string
  default     = ""
}

variable "service" {
  description = "Service name this resource belongs to (e.g., api, frontend, worker)"
  type        = string
  default     = ""
}

################################################################################
# Operational Tags
################################################################################

variable "region" {
  description = "AWS region (e.g., eu-west-1)"
  type        = string
  default     = ""
}

variable "cluster_name" {
  description = "EKS cluster name if applicable"
  type        = string
  default     = ""
}

variable "data_classification" {
  description = "Data sensitivity (e.g., public, internal, confidential, restricted)"
  type        = string
  default     = "internal"

  validation {
    condition     = contains(["public", "internal", "confidential", "restricted"], var.data_classification)
    error_message = "data_classification must be one of: public, internal, confidential, restricted"
  }
}

variable "backup" {
  description = "Whether this resource should be backed up (true/false)"
  type        = string
  default     = "true"
}

variable "criticality" {
  description = "How critical the resource is (low, medium, high, critical)"
  type        = string
  default     = "medium"

  validation {
    condition     = contains(["low", "medium", "high", "critical"], var.criticality)
    error_message = "criticality must be one of: low, medium, high, critical"
  }
}

################################################################################
# Compliance / Governance
################################################################################

variable "compliance" {
  description = "Compliance frameworks (e.g., pci-dss, hipaa, sox, gdpr)"
  type        = string
  default     = ""
}

variable "provisioned_by" {
  description = "Pipeline or user that provisioned (e.g., github-actions, gitlab-ci)"
  type        = string
  default     = ""
}

variable "repository" {
  description = "Source repository URL"
  type        = string
  default     = ""
}

################################################################################
# Additional Tags
################################################################################

variable "additional_tags" {
  description = "Any extra tags to merge in"
  type        = map(string)
  default     = {}
}
