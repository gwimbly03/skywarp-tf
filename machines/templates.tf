resource "proxmox_download_file" "debian_13_template" {
  node_name    = "skywarp"
  datastore_id = "local"
  content_type = "vztmpl"
  url          = "https://download.proxmox.com/images/system/debian-13-standard_13.6-1_amd64.tar.zst"
}


