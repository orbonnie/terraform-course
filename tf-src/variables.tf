variable "repo_count" {
  type        = number
  description = "Number of repos"
  default     = 2
  validation {
    condition     = var.repo_count < 5
    error_message = "Cannot deploy more than 4 repos"
  }
}

variable "env" {
  type        = string
  description = "Deployment environment"
  validation {
    condition     = contains(["dev", "prod"], var.env)
    error_message = "Env must be 'dev' or 'prod'"
  }
}
