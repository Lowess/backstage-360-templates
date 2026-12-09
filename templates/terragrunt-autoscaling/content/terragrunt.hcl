terraform {
  source = "git::https://github.com/Lowess/terraform-aws-autoscaling.git//?ref=master"
}

inputs = {
  aws_region        = ${{ values.awsRegion | dump }}
  vpc_name          = ${{ values.vpcName | dump }}
  app_name          = ${{ values.name | dump }}
  app_ami_name      = ${{ values.amiName | dump }}
  app_ami_owner     = ${{ values.amiOwner | dump }}
  app_key_name      = ${{ values.keyName | dump }}
  app_instance_type = ${{ values.instanceType | dump }}
  app_desired_size  = ${{ values.desiredSize }}
  app_min_size      = 1
  app_max_size      = 2
}
