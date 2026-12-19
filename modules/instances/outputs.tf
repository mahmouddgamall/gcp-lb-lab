
output "instance_names" {

  #google_compute_instance.this — because the resource uses for_each, it's a map: key = instance name ("web1"), value = the instance object.
  # keys(...) — Terraform built-in that takes a map and returns a list of its keys. So this gives ["web1", "web2", "web3"] (well, a list in some order).
  description = "names of the created instances"
  value       = keys(google_compute_instance.this)
}

output "external_ips" {
  description = "map of instance names to external ips"
  value = {
    # iterate over the resource map google_compute_instance.this 
    # the ":" starts the output part of the for
    for name, inst in google_compute_instance.this :
    # left to the => is the new key
    # So the result looks like { "web1" = "34.x.x.x", "web2" = "35.x.x.x", ... }
    name => inst.network_interface[0].access_config[0].nat_ip
  }
}

output "instance_self_links" {
  description = "Self-links of the web VMs"
  value       = [for inst in google_compute_instance.this : inst.self_link]
}
