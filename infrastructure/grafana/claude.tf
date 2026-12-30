resource "grafana_cloud_access_policy" "claude" {
  region       = data.grafana_cloud_stack.morawskim.region_slug
  name         = "claude-telemetry-write"
  display_name = "claude telemetry write"

  scopes = [
    "metrics:write",
    "logs:write",
  ]

  realm {
    type       = "stack"
    identifier = data.grafana_cloud_stack.morawskim.id
  }
}

resource "grafana_cloud_access_policy_token" "lenovo" {
  region           = data.grafana_cloud_stack.morawskim.region_slug
  access_policy_id = grafana_cloud_access_policy.claude.policy_id
  name             = "claude-lenovo"
  display_name     = "claude-lenovo"
}

output "claude_lenovo_telemetry_token" {
  value     = grafana_cloud_access_policy_token.lenovo.token
  sensitive = true
}
