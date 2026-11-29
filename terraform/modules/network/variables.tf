variable "my_public_ip" {
  description = "The public IP address of the user."
  type        = string
  sensitive   = true
}

variable "name_tag" {
  description = "Declare different name tags depending on assignment"
  type = string
}
