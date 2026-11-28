
locals {
  gitlab_runner_defaults = {
    os            = "rocky"
    template_name = "template-rocky-9.8"

    cpu    = 4
    memory = 8192

    resource_pool = "RP-InernalSerivces"
    datastore     = "data2_R10"

    disk_size = 100

    netmask = 24
    gateway = "10.50.60.254"
    network = "PG-V60-Services"
  }

  gitlab_runner_vms = {
    gitlab-runner-01 = {
      ip = "10.50.60.71"
    }
  }

  linux_vms = {
    for name, vm in local.gitlab_runner_vms :
    name => merge(
      local.gitlab_runner_defaults,
      vm,
      {
        vm_name = name
      }
    )
  }
}
