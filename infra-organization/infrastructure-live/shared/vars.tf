variable "terraform_state_bucket" {
  type    = string
  default = "put info here!"
}

variable "terraform_state_bucket_region" {
  type    = string
  default = "put info here!"
}

variable "aws_default_region" {
  type    = string
  default = "put info here!"
}

variable "org_name" {
  type    = string
  default = "put info here!"
}

variable "developer_role_name" {
  type    = string
  default = "Developer"
}

variable "developer_default_arn" {
  type    = string
  default = "arn:aws:iam::aws:policy/PowerUserAccess"
}

### TRANSIT GW ###
variable "region" {
  type        = string
  default     = "us-east-1"
  description = "AWS Region"
}

variable "availability_zones" {
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
  description = "List of availability zones"
}

