variable "pm_api_url" {
  description = "The endpoint URL for the external API"
  default     = "https://192.168.1.21:8006/api2/json"
}

variable "pm_tls_insecure" {
  description = "The endpoint URL for the external API"
  default     = true
}

variable "semaphore" {
  type = map(object({
    console      = string
    cores        = number
    memory       = number
    fuse         = bool
    nesting      = bool
    mount        = string
    target_node  = string
    hostname     = string
    ostemplate   = string
    password     = string
    unprivileged = bool
    storage      = string
    size         = string
    name         = string
    bridge       = string
    ip           = string
  }))
}