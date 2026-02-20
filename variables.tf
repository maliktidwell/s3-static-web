variable "region" {
  type        = string
  description = "region of the infrastructure"
  default     = "us-east-2"
}

variable "project_name" {
  type        = string
  description = "name of the project"
  default     = "static-website"
}

variable "enable_cloudfront_logging" {
  type        = bool
  description = "enabling cloudfront to be able to access the logs in the log bucket"
  default     = true
}