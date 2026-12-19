variable "region" {
  description = "Region for the static IP and target pool"
  type        = string
}

variable "instance_self_links" {
  description = "list of VM self-links to add to the target pool"
  type        = list(string)
}