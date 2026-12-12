# AWS Multi-Account Foundation

[![CI](https://github.com/hf-monteiro/aws-tf-multi-acc/actions/workflows/ci.yml/badge.svg)](https://github.com/hf-monteiro/aws-tf-multi-acc/actions/workflows/ci.yml)

Terraform and Terragrunt code for an AWS Organizations multi-account foundation: a management account that creates the member accounts and cross-account roles, a security account that holds every IAM user and the central CloudTrail bucket, and member accounts that users reach by assuming roles. A shared account holds a Transit Gateway and the environment VPCs.

## Architecture

```mermaid
flowchart TD
    MGMT["Management Account\nAWS Organizations · member accounts\nBilling role · Terragrunt roles"]
    SEC["Security Account\nIAM users + groups · password policy\nCloudTrail S3 bucket"]
    SHARED["Shared Account\nTransit Gateway + route table\nVPCs: prod 10.1/16 · stage 10.2/16 · dev 10.0/16"]
    DEV["Dev Account"]
    STAGE["Stage Account"]
    PROD["Prod Account"]
    S3["S3 + DynamoDB\nTerraform state + locks"]

    MGMT -- "creates" --> SEC & SHARED & DEV & STAGE & PROD

    SEC -- "assume Administrator / Developer" --> DEV & STAGE & PROD & SHARED
    SEC -- "assume Billing" --> MGMT

    DEV & STAGE & PROD & SHARED -- "CloudTrail logs" --> SEC

    TG["Terragrunt\n(TerragruntAdministrator role)"] --> S3
```

| Stack | What it creates |
|-------|-----------------|
| `master/organization` | The organization, the five member accounts, an account alias, `Administrator` roles in each member account (trusting the security account), a `Billing` role in the management account, and `TerragruntAdministrator` / `TerragruntReader` roles. |
| `master/temp-admin` | A temporary IAM user that can assume the admin roles. Its secret key is encrypted with a Keybase PGP key. |
| `infrastructure-live/security` | IAM groups for admins and developers per environment, example users, a strict password policy, a self-service credentials policy, and the S3 bucket and trail for CloudTrail. |
| `infrastructure-live/{dev,stage,prod}` | Account alias, a multi-region CloudTrail trail that writes to the security account's bucket, and a `Developer` role. |
| `infrastructure-live/shared` | The same baseline, plus a Transit Gateway with a route table and three VPCs with public and private subnets (no NAT). |
| `utility/one-time-login` | A console password for one user, encrypted with Keybase. |

The VPCs all live in the shared account, and the Transit Gateway is created without VPC attachments or RAM sharing, so the networking is a starting point rather than connected environments. There are no service control policies.

## Repository Structure

```
infra-organization/
├── terragrunt.hcl             # Root config: S3 state, TerragruntAdministrator role, shared.hcl vars
├── shared.hcl                 # Org name, account emails, state bucket, policy ARNs
├── master/
│   ├── init.sh                # Bootstrap script (see Usage)
│   ├── organization/          # AWS Organizations, accounts, cross-account roles
│   └── temp-admin/            # Temporary bootstrap admin user
├── infrastructure-live/
│   ├── security/              # IAM users and groups, password policy, CloudTrail bucket
│   ├── shared/                # Transit Gateway, VPCs per environment
│   ├── dev/                   # Dev account baseline
│   ├── stage/                 # Stage account baseline
│   └── prod/                  # Prod account baseline
├── utility/
│   └── one-time-login/        # One-time console password for a user
└── infrastructure-modules/
    ├── aws-vpc/               # VPC + IGW
    ├── aws-subnet/            # Public/private subnets, optional NAT gateway or instance
    ├── aws-utils/             # Region and AZ short-code maps
    ├── transit_gateway/       # TGW, route table, attachments, RAM sharing
    ├── transit_gateway_route/ # TGW static routes
    ├── subnet_route/          # Subnet route table entries
    ├── cross-account-role/    # IAM role assumable from another account
    ├── iam-user-group/        # IAM user with group memberships
    └── assume-role-policy/    # Policy allowing a group to assume a role
```

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) 1.5 or later and [Terragrunt](https://terragrunt.gruntwork.io/docs/getting-started/install/)
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
- A management (master) account with an IAM user named `terraform-init` that has admin rights
- An S3 bucket and DynamoDB table for state and locks, set in `terragrunt.hcl` and `shared.hcl` (both ship with `put info here` placeholders)
- A [Keybase](https://keybase.io) account with a PGP key, used to encrypt the temporary admin's secret key and one-time passwords
- Real email addresses for the five member accounts in `shared.hcl`

## Usage

1. Fill in the placeholders in `infra-organization/terragrunt.hcl` and `infra-organization/shared.hcl`.

2. Bootstrap from the management account with the `terraform-init` user's keys:
```shell
cd infra-organization/master
./init.sh -a <access_key> -s <secret_key> -k <keybase_profile> [-u <user_name>]
```
The script applies `organization` with local state, moves the state to S3, creates the temporary admin, applies the security, prod, stage and shared stacks with the admin's keys, and prints the console sign-in and switch-role URLs. With `-u`, it also creates a one-time console password for that user. Pass `-l` on later runs to skip the local-state step.

3. After bootstrap, apply changes to account stacks with Terragrunt (account stacks depend on `security`):
```shell
cd infra-organization/infrastructure-live
terragrunt run-all plan
terragrunt run-all apply
```

Known issues in `init.sh`: it copies `overrides/backend_local_override.tf`, which is not in the repository, so the first run stops at that step; it runs `terragrunt init` but not `apply` for the dev account; and `set -x` echoes the access keys passed on the command line.

## License

Released under the [MIT License](LICENSE). The modules `aws-vpc`, `aws-subnet`, `aws-utils`, `transit_gateway`, `transit_gateway_route` and `subnet_route` in `infra-organization/infrastructure-modules/` are adapted from [Cloud Posse](https://github.com/cloudposse) modules and remain under the Apache License 2.0; see the `LICENSE` file in each module folder.
