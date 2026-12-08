resource "proxmox_node_firewall" "skywarp" {
  node_name           = "skywarp"
  enabled             = true
  log_level_in        = "alert"
  log_level_out       = "alert"
  log_level_forward   = "alert"
  ndp                 = true
  nftables            = true
  nosmurfs            = true
  smurf_log_level     = "alert"
  tcp_flags_log_level = "alert"

}

