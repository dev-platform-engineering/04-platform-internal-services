output "gitlab_runner_vms" {
  description = "Created GitLab Runner VMs"

  value = {
    for k, vm in module.linux_vm :
    k => {
      id         = vm.id
      name       = vm.name
      uuid       = vm.uuid
      ip_address = vm.ip_address
    }
  }
}