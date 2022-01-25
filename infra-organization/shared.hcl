# must match the terragrunt.remote_state.config in terraform.tfvars
terraform_state_bucket          = "put info here!"
terraform_state_bucket_region   = "us-east-1"
terraform_state_dynamodb_table  = "put info here!"
cloudtrail_bucket_name          = "put info here!"

aws_default_region         = "us-east-1"
org_name                   = "put info here!"

security_acct_email        = "security@example.com"
prod_acct_email            = "prod@example.com"
stage_acct_email           = "stage@example.com"
dev_acct_email             = "dev@example.com"
shared_acct_email          = "shared@example.com"

administrator_default_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
developer_default_arn     = "arn:aws:iam::aws:policy/PowerUserAccess"
billing_default_arn       = "arn:aws:iam::aws:policy/job-function/Billing"
developer_role_name       = "Developer"
