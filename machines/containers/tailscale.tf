resource "proxmox_virtual_environment_container" "tailscale" {
  node_name    = "skywarp"
  vm_id        = 101
  unprivileged = true
  start_on_boot = true

  initialization {
    hostname = "tailscale"

    ip_config {
      ipv4 {
        address = "dhcp"
      }
      ipv6 {
        address = "auto"
      }
    }
  }

  cpu {
    cores = 1
  }

  memory {
    dedicated = 512
  }

  disk {
    datastore_id = "local-lvm"
    size         = 4
  }

  operating_system {
    template_file_id = var.debian_13_template_id
    type             = "debian"
  }

  network_interface {
    name   = "eth0"
    bridge = "vmbr1"
    vlan_id = 60
  }

  device_passthrough {
    path = "/dev/net/tun"
  }
}
