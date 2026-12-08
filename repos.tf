resource "proxmox_apt_standard_repository" "no_subscription" {
  node   = "skywarp"
  handle = "no-subscription"
}

resource "proxmox_apt_repository" "no_subscription" {
  node      = "skywarp"
  file_path = proxmox_apt_standard_repository.no_subscription.file_path
  index     = proxmox_apt_standard_repository.no_subscription.index
  enabled   = true
}

resource "proxmox_apt_repository" "enterprise" {
  node      = "skywarp"
  file_path = "/etc/apt/sources.list.d/pve-enterprise.sources"
  index     = 0
  enabled   = false
}
