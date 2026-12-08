resource "proxmox_network_linux_bridge" "vmbr0" {
  depends_on = [
  ]

  node_name = "skywarp"
  name      = "vmbr0"

  comment = "vmbr0 public to private "

  ports = [
    "enp4s0"
  ]

  vlan_aware = false
}


resource "proxmox_network_linux_bridge" "vmbr1" {
  depends_on = [
  ]

  node_name = "skywarp"
  name      = "vmbr1"

  gateway="192.168.1.1"

  address = "192.168.1.2/24"

  comment = "vmbr1 is for internal infra"

  ports = [
    "enp6s0f0"
  ]

  vlan_aware = true
  vids       = "2-4094"
}

resource "proxmox_network_linux_bridge" "vmbr2" {
  depends_on = [
  ]

  node_name = "skywarp"
  name      = "vmbr2"

  comment = "vmbr2 other stuff "

  ports = [
    "enp6s0f1"
  ]

  vlan_aware = false
}
