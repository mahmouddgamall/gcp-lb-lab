data "google_compute_network" "default" {
  name = "default"
}

resource "google_compute_firewall" "www_firewall_network_lb" {
  name = "www-firewall-network-lb"
  # Note: this is the data created before on line 1
  network   = data.google_compute_network.default.name
  direction = "INGRESS"

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["network-lb-tag"]
}

data "google_compute_image" "debian" {
  project = "debian-cloud"
  family  = "debian-12"
}

module "instances" {
  source         = "./modules/instances"
  network_name   = data.google_compute_network.default.name
  instance_names = ["web1", "web3", "web2"]
  zone           = var.zone
  image          = data.google_compute_image.debian.self_link
}


module "loadbalancer" {
  source              = "./modules/loadbalancer"
  region              = var.region
  instance_self_links = module.instances.instance_self_links
}


resource "google_compute_firewall" "fw_allow_health_check" {
  name    = "fw-allow-health-check"
  network = data.google_compute_network.default.name

  direction = "INGRESS"
  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
  source_ranges = ["130.211.0.0/22", "35.191.0.0/16"]
  target_tags   = ["allow-health-check"]
}

module "http_loadbalancer" {
  source = "./modules/http_loadbalancer"

  zone         = var.zone
  network_name = data.google_compute_network.default.name
  image        = data.google_compute_image.debian.self_link
  # machine_type and tags use module defaults
}