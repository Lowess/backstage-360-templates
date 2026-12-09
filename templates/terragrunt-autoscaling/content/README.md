# ${{ values.name }}

This repository was created by the Backstage AWS Autoscaling workshop template.
Its `terragrunt.hcl` consumes the
[terraform-aws-autoscaling](https://github.com/Lowess/terraform-aws-autoscaling)
module from the `master` branch.

## Deploy from a workshop AWS account

1. Check that the selected VPC, application AMI, and EC2 key pair exist in
   `${{ values.awsRegion }}` and that your AWS credentials target the right account.
2. Run `terragrunt run -- init`, then `terragrunt run -- plan`.
3. Review the plan before running `terragrunt run -- apply`.
4. When finished, run `terragrunt run -- destroy`.

The upstream `master` branch is currently an exercise skeleton: its `alb.tf`
and `asg.tf` are empty. Until those files are implemented, the plan will not
create an ALB or Auto Scaling group. Replace the `source` ref with a tested tag
when a complete module is available.

This example stores Terraform state locally. Keep the generated state file
while the deployment exists; do not commit it to GitHub. For a shared runner,
configure a remote S3 backend with a separate state key for each deployment.
