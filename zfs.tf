resource "proxmox_storage_zfspool" "storage-media" {
  id    = "storage-media"
  nodes = ["skywarp"]

  zfs_pool       = "storage"
  content        = ["images"]
  disable        = false
  thin_provision = false
  blocksize      = "16k"
}

