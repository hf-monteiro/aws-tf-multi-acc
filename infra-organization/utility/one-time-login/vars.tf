variable "user_name" {
  description = "Enter the user name of the existing user"
}

variable "keybase" {
  description = "Enter the keybase profile to encrypt the temporary password (to decrypt: terraform output temp_password | base64 --decode | keybase pgp decrypt)"
}

variable "security_acct_id" {
  description = "Account ID of the security account where the user lives"
}
variable "aws_default_region" {
  default = "us-east-1"
}

variable "terraform_state_bucket" {
  default = "put info here!"
}

variable "terraform_state_bucket_region" {
  default = "us-east-1"
}