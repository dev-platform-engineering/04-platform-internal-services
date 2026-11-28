data "vsphere_datacenter" "datacenter" {
  name = var.datacenter
}

data "vsphere_folder" "vm_folder" {
  path = var.vm_folder_path
}

data "vsphere_resource_pool" "resource_pool" {
  name          = local.gitlab_runner_defaults.resource_pool
  datacenter_id = data.vsphere_datacenter.datacenter.id
}

data "vsphere_datastore" "datastores" {
  for_each = var.datastores

  name          = each.value
  datacenter_id = data.vsphere_datacenter.datacenter.id
}

data "vsphere_network" "networks" {
  for_each = toset([
    var.pg_v60_services,
    var.external_services_portgroup
  ])

  name          = each.value
  datacenter_id = data.vsphere_datacenter.datacenter.id
}

data "vsphere_virtual_machine" "templates" {
  for_each = toset([
    local.gitlab_runner_defaults.template_name
  ])

  name          = each.value
  datacenter_id = data.vsphere_datacenter.datacenter.id
}