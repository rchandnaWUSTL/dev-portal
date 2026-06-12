variable "instana_production_endpoint_token" {
  description = "Instana API token. If null, provider can read INSTANA_API_TOKEN env var."
  type        = string
  sensitive   = true
  default     = null
}

variable "instana_production_endpoint" {
  description = "Instana tenant endpoint, e.g. tenant-org.instana.io. If null, provider can read INSTANA_ENDPOINT env var."
  type        = string
  default     = null
}

variable "website_name" {
  description = "Website monitoring config name to create in Instana."
  type        = string
  default     = "developer.hashicorp.com"
}

# -------------------------
# Vercel
# -------------------------
variable "vercel_api_token" {
  description = "Vercel API token. Can also be set via VERCEL_API_TOKEN env var."
  type        = string
  sensitive   = true
  default     = null
}

variable "vercel_team_slug" {
  description = "Vercel team slug (the part after vercel.com/ in your team URL)."
  type        = string
  default     = "hashicorp"
}

variable "vercel_project_id" {
  description = "Vercel project ID. Find it in Project Settings → General."
  type        = string
  default     = "prj_kxbbGoGdwKkIuEsMRVwetBX5lmgg"
}

variable "env_targets" {
  description = "Vercel deployment targets to set the variables on."
  type        = list(string)
  default     = ["production", "preview"]
}
