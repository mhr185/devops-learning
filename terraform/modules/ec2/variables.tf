variable "instance_type" {
  description = "The type of EC2 instance to create."
  type        = string
}

variable "ami_id" {
  description = "The ID of the AMI to use for the EC2 instance."
  type        = string
  default     = "ami-05855828e1e2be542"
}

variable "subnet_id" {
  description = "The ID of the subnet to launch the instance in."
  type        = string
}

variable "security_group_id" {
  description = "The ID of the security group to associate with the instance."
  type        = string
}

variable "instance_profile_id" {
  description = "The ID of the IAM instance profile to associate with the instance."
  type        = string
}

variable "user_data" {
  description = "Rendered user data (bash script or cloud-config) for the instance"
  type        = string
  default     = null
}

variable "user_data_base64" {
  description = "Base64 encoded user data for the instance"
  type        = string
  default     = null
}

variable "name_tag" {
  description = "Declare different name tags depending on assignment"
  type = string
}
