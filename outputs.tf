output "vm_external_ips" {
  value = module.instances.external_ips
}


output "vm_instance_names" {
  description = "Names of the web VMs"
  value       = module.instances.instance_names
}

output "network_lb_ip" {
  description = "External IP of the load balancer"
  value       = module.loadbalancer.lb_ip
}

output "http_lb_ip" {
  description = "External IP of the HTTP load balancer (Task 3)"
  value       = module.http_loadbalancer.lb_ip
}