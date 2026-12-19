# 1. Instance template
resource "google_compute_instance_template" "lb_backend_template" {
  name         = "lb-backend-template"
  machine_type = var.machine_type
  tags         = var.tags
  # disk / boot disk → image = ?
  disk {
    source_image = var.image
    auto_delete  = true
    boot         = true
  }
  # network_interface { network = ? }
  network_interface {
    network = var.network_name
    access_config {

    }
  }
  # metadata_startup_script = ?   (reuse the same Apache startup idea)
  metadata_startup_script = <<-EOF
  #!/bin/bash
  apt-get update
  apt-get install -y apache2
  service apache2 restart
  echo "<h3>Page served from: $(hostname)</h3>" | tee /var/www/html/index.html
EOF
  lifecycle {
    create_before_destroy = true
  }
}

# 2. Managed instance group
resource "google_compute_instance_group_manager" "lb_backend_group" {
  name               = "lb-backend-group"
  zone               = var.zone
  base_instance_name = "lb-backend-group"
  version {
    instance_template = google_compute_instance_template.lb_backend_template.id

  }
  target_size = 2
  named_port {
    name = "http"
    port = 80
  } # needed for backend service
}

# 3. Health check
resource "google_compute_health_check" "http_basic_check" {
  name = "http-basic-check"
  http_health_check { port = 80 }
}

# 4. Backend service
resource "google_compute_backend_service" "default" {
  name          = "web-backend-service" # lab doesn't mandate this name
  protocol      = "HTTP"
  port_name     = "http"
  health_checks = [google_compute_health_check.http_basic_check.id]
  backend { group = google_compute_instance_group_manager.lb_backend_group.instance_group }
}

# 5. URL map
resource "google_compute_url_map" "web_map_http" {
  name            = "web-map-http"
  default_service = google_compute_backend_service.default.id
}

# 6. Target HTTP proxy
resource "google_compute_target_http_proxy" "http_lb_proxy" {
  name    = "http-lb-proxy"
  url_map = google_compute_url_map.web_map_http.id
}

# 7. Global external IP
resource "google_compute_global_address" "lb_ipv4_1" {
  name       = "lb-ipv4-1"
  ip_version = "IPV4"
}

# 8. Global forwarding rule
resource "google_compute_global_forwarding_rule" "default" {
  name       = "http-content-rule" # lab doesn't mandate; pick a clear name
  target     = google_compute_target_http_proxy.http_lb_proxy.id
  port_range = "80"
  ip_address = google_compute_global_address.lb_ipv4_1.id
}