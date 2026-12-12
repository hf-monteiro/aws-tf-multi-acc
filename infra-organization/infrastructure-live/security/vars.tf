variable "cloudtrail_bucket_name" {
  type    = string
  default = "put info here!"
}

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
/*
## VPC ##

variable "cidr_vpc" {
  type = string
    default = "10.3.0.0/16"
}

variable "az" {
  type = string
    default = "us-east-1c"
}

variable "cidr_sub" {
  type = string
    default = "10.3.1.0/24"
}

variable "instance_tenancy" {
  type = string
    default = "default"
}*/