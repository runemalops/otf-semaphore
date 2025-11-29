terraform {
  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "3.0.2-rc05"
    }
  }
}

provider "proxmox" {
  # Configuration options
  pm_api_url      = var.pm_api_url
  pm_tls_insecure = var.pm_tls_insecure
}