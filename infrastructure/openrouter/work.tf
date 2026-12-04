resource "openrouter_workspace" "work" {
  name                             = "Work"
  slug                             = "work"
  description                      = "Work workspace"
  default_text_model               = "anthropic/claude-sonnet-5.5"
  default_provider_sort            = "price"
  io_logging_sampling_rate         = 1
  is_data_discount_logging_enabled = false
}

resource "openrouter_api_key" "work" {
  name                  = "work-key"
  workspace_id          = openrouter_workspace.work.id
  limit                 = 3
  limit_reset           = "monthly"
  include_byok_in_limit = true
}

output "work_key" {
  description = "API key for Work workspace"
  value       = openrouter_api_key.work.key
  sensitive   = true
}
