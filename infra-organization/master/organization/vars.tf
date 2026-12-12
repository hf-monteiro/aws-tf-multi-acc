variable "terraform_init_user_name" {
  type    = string
  default = "terraform-init"
}

variable "administrator_default_arn" {
  type    = string
  default = "arn:aws:iam::aws:policy/AdministratorAccess"
}

variable "billing_default_arn" {
  type    = string
  default = "arn:aws:iam::aws:policy/job-function/Billing"
}

variable "aws_default_region" {
  type    = string
  default = "us-east-1"
}

variable "org_name" {
  type    = string
  default = "put info here!"
}

variable "terraform_state_bucket" {
  type    = string
  default = "put info here!"
}
variable "terraform_state_dynamodb_table" {
  type    = string
  default = "put info here!"
}

variable "security_acct_email" {
  type    = string
  default = "security@example.com"
}

variable "prod_acct_email" {
  type    = string
  default = "prod@example.com"
}

variable "stage_acct_email" {
  type    = string
  default = "stage@example.com"
}

variable "dev_acct_email" {
  type    = string
  default = "dev@example.com"
}

variable "shared_acct_email" {
  type    = string
  default = "shared@example.com"
}

