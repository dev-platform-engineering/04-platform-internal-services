
# vSphere connection

variable "vsphere_server" {
  description = "The vSphere server address"
  type        = string
}

variable "vsphere_user" {
  description = "The vSphere username"
  type        = string
}

variable "vsphere_password" {
  description = "The vSphere password"
  type        = string
  sensitive   = true
}

# VMware infrastructure

variable "datacenter" {
  description = "The vSphere datacenter name"
  type        = string
}

variable "esxi_host" {
  description = "The ESXi host name"
  type        = string
}

variable "datastores" {
  description = "Map of logical datastore names to vSphere datastore names"
  type        = map(string)
}

variable "vm_folder_path" {
  description = "Existing vSphere VM folder inventory path"
  type        = string
}

variable "pg_v60_services" {
  description = "Internal services VLAN 60 port group"
  type        = string
}

variable "external_services_portgroup" {
  description = "External services port group"
  type        = string
}

# variable "template_name" {
#   description = "Existing VM template name"
#   type        = string
# }
