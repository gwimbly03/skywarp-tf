resource "proxmox_virtual_environment_vm" "opnsense" {
  name          = "OPNsense"
  node_name     = "skywarp"
  vm_id         = 100
  tags          = ["network"]
  on_boot       = true
  started       = false
  boot_order    = ["scsi0", "ide2", "net0"]
  scsi_hardware = "virtio-scsi-single"

  agent {
    enabled = true
  }

  cpu {
    type    = "host"
    cores   = 4
    sockets = 1
    numa    = false
  }

  memory {
    dedicated = 10240
  }

  operating_system {
    type = "l26"
  }

  startup {
    order = 1
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    iothread     = true
    size         = 20
  }

  cdrom {
    interface = "ide2"
    file_id   = proxmox_download_file.opnsense_iso.id
  }

  # net0 — WAN
  network_device {
    bridge      = "vmbr0"
    model       = "virtio"
    mac_address = "BC:24:11:62:9C:A1"
    firewall    = true
  }

  # net1 — LAN
  network_device {
    bridge      = "vmbr1"
    model       = "virtio"
    mac_address = "BC:24:11:4E:ED:A6"
    firewall    = true
  }

  smbios {
    uuid = "c8670480-776d-4f5f-84e7-993e70fc8188"
  }
}
resource "proxmox_download_file" "opnsense_iso" {
  node_name               = "skywarp"
  datastore_id            = "local"
  content_type            = "iso"
  url                     = "https://mirrors.nycbug.org/pub/opnsense/releases/mirror/OPNsense-26.7-dvd-amd64.iso.bz2"
  file_name               = "OPNsense-26.7-dvd-amd64.iso"
  decompression_algorithm = "bz2"
  checksum_algorithm      = "sha256"
  checksum                = "95cafedda6d5b22ce832e249dc2309110fbee19f813ad78cf28bb3d387186bfb"
  overwrite               = false
}

