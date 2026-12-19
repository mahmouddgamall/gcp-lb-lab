output "lb_ip" {
  description = "Global external IP of the HTTP load balancer"
  value       = google_compute_global_address.lb_ipv4_1.address
}