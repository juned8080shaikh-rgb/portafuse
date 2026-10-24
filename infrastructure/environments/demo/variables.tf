variable "aws_region" {
  description = "AWS Region for the Portafuse demo."
  type        = string
  default     = "ap-south-1"
}

variable "name_prefix" {
  description = "Prefix used in resource Name tags."
  type        = string
  default     = "portafuse-demo"
}

variable "ami_id" {
  description = "Pinned Amazon Linux 2023 x86-64 AMI for the demo."
  type        = string

  validation {
    condition     = can(regex("^ami-[0-9a-f]+$", var.ami_id))
    error_message = "ami_id must be a valid AMI identifier."
  }
}