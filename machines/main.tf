module "containers" {
  source                = "./containers"
  debian_13_template_id = proxmox_download_file.debian_13_template.id
}

module "vms" {
  source = "./vms"
}
