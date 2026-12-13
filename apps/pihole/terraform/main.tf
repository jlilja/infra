locals {
  jameson_tls_terminated_services = [
    "dns.liljalab.com",
    "immich.liljalab.com",
    "jameson.liljalab.com",
    "mediaserver.liljalab.com",
    "truenas.liljalab.com",
    "warracker.liljalab.com",
    # "cloudkey.liljalab.com",
    # "plex.liljalab.com",
    # "router.liljalab.com",
  ]
}

resource "pihole_local_dns" "local_domains" {
  for_each = toset(local.jameson_tls_terminated_services)

  hostname = each.value
  ip       = "192.168.86.20"
}

resource "pihole_local_dns" "device_baileys" {
  hostname = "baileys.liljalab.com"
  ip       = "192.168.86.36"
}
