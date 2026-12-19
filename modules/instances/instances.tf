resource "google_compute_instance" "this" {
  for_each = var.instance_names

  name         = each.key
  machine_type = var.machine_type
  zone         = var.zone
  tags         = var.tags

  # TODO: boot_disk block
  boot_disk {
    initialize_params {
      image = var.image
    }
  }

  # TODO: network_interface block
  network_interface {
    network = var.network_name
    # assign an ephemeral external IP
    access_config {

    }
  }

  # TODO: metadata_startup_script =
  # templatefile(path, vars) -> reads the file at path, 
  # replaces ${web_number} in it with the value from the vars map, 
  # and returns the result as a string.
  metadata_startup_script = templatefile("${path.module}/startup.sh.tpl", {
    web_number = each.key
  })
}