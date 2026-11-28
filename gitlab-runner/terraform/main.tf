module "linux_vm" {
  source = "../../terraform/modules/linux-vm"

  providers = {
    vsphere = vsphere
  }

  for_each = local.linux_vms

  name   = each.value.vm_name
  cpu    = each.value.cpu
  memory = each.value.memory

  guest_id = data.vsphere_virtual_machine.templates[
    each.value.template_name
  ].guest_id

  firmware = data.vsphere_virtual_machine.templates[
    each.value.template_name
  ].firmware

  scsi_type = data.vsphere_virtual_machine.templates[
    each.value.template_name
  ].scsi_type

  # Existing vCenter inventory
  vm_folder = "TST/InternalServices"

  resource_pool_id = data.vsphere_resource_pool.resource_pool.id

  datastore_id = data.vsphere_datastore.datastores[
    each.value.datastore
  ].id

  template_uuid = data.vsphere_virtual_machine.templates[
    each.value.template_name
  ].id

  # Network configuration
  ipv4_address = each.value.ip
  ipv4_netmask = each.value.netmask
  ipv4_gateway = each.value.gateway

  disk_size = each.value.disk_size

  network_interfaces = [
    {
      network_id = data.vsphere_network.networks[
        each.value.network
      ].id

      adapter_type = "vmxnet3"
    }
  ]
}