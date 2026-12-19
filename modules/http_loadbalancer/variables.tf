variable "network_name" {
  description = "Contains the network name"
  type        = string
}


variable "zone" {
  description = "TYhe used zone"
  type        = string
}

variable "machine_type" {
  description = "Contains the machine type used for all the VMs"
  type        = string
  default     = "e2-medium"
}

variable "tags" {
  description = "firewall target tags"
  type        = list(string)
  # an argument passed to a resource, and this resource only accepts lists
  default = ["allow-health-check"]
}

variable "image" {
  description = "image link passed from the root"
  type        = string
}

