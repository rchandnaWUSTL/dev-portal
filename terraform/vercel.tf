resource "vercel_project_environment_variable" "instana_website_key" {
  project_id = var.vercel_project_id
  team_id    = var.vercel_team_slug
  key        = "NEXT_PUBLIC_INSTANA_WEBSITE_MONITORING_KEY"
  value      = instana_website_monitoring_config.devdot.id
  target     = var.env_targets
  sensitive = true
  comment   = "API key for Instana website monitoring, set by Terraform. Do not edit manually."
}
