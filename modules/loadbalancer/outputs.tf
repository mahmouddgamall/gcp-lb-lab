output "lb_ip" {
  description = "The External IP of the load balancer"
  value       = google_compute_address.network_lb_ip_1.address
}

output "target_pool_self_link" {
  description = "Self_link of the target pool"
  value       = google_compute_target_pool.www_pool.self_link
}