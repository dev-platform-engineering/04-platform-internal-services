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
  description = "The vSphere server address"
  type        = string
}

variable "resource_pool_name" {
  description = "Root resource pool name"
  type        = string
}

variable "datastores" {
  description = "Map of logical datastore names to vSphere datastore names"
  type        = map(string)
}

variable "vm_folder" {
  description = "The VM folder inventory path"
  type        = string
}

variable "network" {
  description = "The port group name"
  type        = string
}

variable "external_services_portgroup" {
  type = string
}


variable "template_name" {
  description = "The VM template name"
  type        = string
}

# GitLab Runner VM

variable "vm_name" {
  description = "GitLab Runner VM name"
  type        = string
  default     = "gitlab-runner-01"
}

variable "cpu" {
  type    = number
  default = 4
}

variable "memory" {
  type    = number
  default = 8192
}

variable "disk_size" {
  type    = number
  default = 100
}

variable "ip_address" {
  type = string
}

variable "netmask" {
  type    = number
  default = 24
}

variable "gateway" {
  type = string
}

variable "domain" {
  type    = string
  default = "platform.internal"
}

variable "pg_v60_services" {
  description = "Internal services VLAN 60 port group"
  type        = string
}

variable "external_services_portgroup" {
  description = "External services port group"
  type        = string
}