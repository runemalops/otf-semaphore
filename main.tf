resource "proxmox_lxc" "semaphore" {
  # one droplet for each element of var.droplet
  for_each = var.semaphore

  console      = each.value.console
  cores        = each.value.cores
  memory       = each.value.memory
  target_node  = each.value.target_node
  hostname     = each.value.hostname
  ostemplate   = each.value.ostemplate
  password     = each.value.password
  unprivileged = each.value.unprivileged

  features {
    fuse    = each.value.fuse
    nesting = each.value.fuse
    mount   = each.value.mount
  }

  rootfs {
    storage = each.value.storage
    size    = each.value.size
  }

  network {
    name   = each.value.name
    bridge = each.value.bridge
    ip     = each.value.ip
  }
}