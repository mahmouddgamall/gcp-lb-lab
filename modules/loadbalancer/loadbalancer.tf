resource "google_compute_address" "network_lb_ip_1" {
  name   = "network-lb-ip-1"
  region = var.region
}

resource "google_compute_target_pool" "www_pool" {
  name          = "www-pool"
  region        = var.region
  instances     = var.instance_self_links
  health_checks = [google_compute_http_health_check.basic_check.id]
}


resource "google_compute_forwarding_rule" "www_rule" {
  name       = "www-rule"
  region     = var.region
  target     = google_compute_target_pool.www_pool.id
  ip_address = google_compute_address.network_lb_ip_1.address
  port_range = "80"

}

resource "google_compute_http_health_check" "basic_check" {
  name = "basic-check"
}