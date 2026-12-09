variable "docdb_event_subscriptions" {
  description = <<EOT
Map of docdb_event_subscriptions, attributes below
Required:
    - sns_topic_arn
Optional:
    - enabled
    - event_categories
    - name
    - name_prefix
    - region
    - source_ids
    - source_type
    - tags
    - tags_all
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    sns_topic_arn    = string
    enabled          = optional(bool)
    event_categories = optional(set(string))
    name             = optional(string)
    name_prefix      = optional(string)
    region           = optional(string)
    source_ids       = optional(set(string))
    source_type      = optional(string)
    tags             = optional(map(string))
    tags_all         = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

