# !!! add fgitlab-runner/terraform/terraform.tfvars using gitlab-runner/terraform.tfvars.example
cd gitlab-runner/terraform

terraform init
terraform validate
terraform plan
terraform apply