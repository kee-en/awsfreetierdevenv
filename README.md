# AWS Free Tier Development Box

This Terraform configuration deploys an Ubuntu EC2 development instance, an
Elastic IP, a restricted SSH security group, and an optional SSH key pair.
Cloud-init installs basic development tools.

## AWS billing and the Free Tier

The Free Tier does **not guarantee that AWS will charge you no money**. This
configuration is intended to use Free Tier-eligible resources, but charges can
still occur if your account has no remaining allowance, usage exceeds the
monthly limits, or resources outside this configuration are running.

To reduce the risk of charges:

- Stop or destroy the instance when it is not in use.
- Monitor AWS Budgets and enable billing/anomaly alerts.
- Check the AWS Billing dashboard regularly.
- Keep the instance at the configured size (`t2.micro`) and storage limit.
- Restrict SSH access with `ssh_cidr` instead of allowing `0.0.0.0/0`.
- Remove the Elastic IP and destroy the infrastructure when the dev box is no
  longer needed.
- Confirm current AWS Free Tier limits for your account and region before use.

AWS Budgets and alerts notify you about spending; they do not automatically stop
AWS resources or prevent all charges. Only stopping/destroying resources,
meeting Free Tier limits, or using available AWS credits can prevent further
usage charges.

## Deploy

Configure AWS credentials using the AWS CLI or environment variables, then:

```sh
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

Set one of `public_key` or `existing_key_name` in `terraform.tfvars`.
`public_key` should contain the SSH public key, for example:

```hcl
public_key = "ssh-ed25519 AAAA..."
ssh_cidr   = "203.0.113.10/32"
```

Alternatively, use an EC2 key pair that already exists in the target region:

```hcl
existing_key_name = "my-key-pair"
ssh_cidr          = "203.0.113.10/32"
```

After apply, use the `ssh_command` output. Remove the deployment with:

```sh
terraform destroy
```
