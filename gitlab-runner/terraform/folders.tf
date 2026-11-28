module "main_folders" {
  source        = "../modules/folders"
  datacenter_id = data.vsphere_datacenter.dc.id

  folders = {
    InternalServices    = { path = "InternalServices", type = "vm" }
  }
}

