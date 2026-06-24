output "tags" {
  description = "Complete map of all tags to apply to resources"
  value       = local.tags
}

output "required_tags" {
  description = "Only the required/mandatory tags"
  value       = local.required_tags
}

output "asg_tags" {
  description = "Tags formatted for Auto Scaling Groups (list of maps with propagate_at_launch)"
  value = [
    for k, v in local.tags : {
      key                 = k
      value               = v
      propagate_at_launch = true
    }
  ]
}
