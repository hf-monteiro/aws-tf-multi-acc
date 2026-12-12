variable "user_name" {
  type        = string
  description = "Enter the user name of the existing user"
}

variable "keybase" {
  type        = string
  description = "Enter the keybase profile to encrypt the temporary password (to decrypt: terraform output temp_password | base64 --decode | keybase pgp decrypt)"
}

variable "security_acct_id" {
  type        = string
  description = "Account ID of the security account where the user lives"
}
variable "aws_default_region" {
  type    = string
  default = "us-east-1"
}

