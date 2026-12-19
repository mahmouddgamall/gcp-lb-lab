variable "network_name" {
  description = "Contains the network name"
  type        = string
}

variable "instance_names" {
  description = "set of names for each instance (web1, web2 and web3)"
  # for each only accepts a set of strings
  type = set(string)
}

variable "zone" {
  description = "TYhe used zone"
  type        = string
}

variable "machine_type" {
  description = "Contains the machine type used for all the VMs"
  type        = string
  default     = "e2-small"
}

variable "tags" {
  description = "firewall target tags"
  type        = list(string)
  # an argument passed to a resource, and this resource only accepts lists
  default = ["network-lb-tag"]
}

variable "image" {
  description = "image link passed from the root"
  type        = string
}

