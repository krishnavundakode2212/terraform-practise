variable "ami_id" {
  description = "The AMI ID to use for the instance"
  type        = string
  default     = ""
}
variable "instance_type" {
  description = "The type of instance to create"
  type        = string
  default     = ""
}
variable "tags" {
  description = "The tags to apply to the instance"
  type        = string
  default     = ""
}

variable "ami_id_2" {
  description = "The AMI ID to use for the instance"
  type        = string
  default     = ""
}
variable "instance_type_2" {
  description = "The type of instance to create"
  type        = string
  default     = ""
}
variable "tags_2" {
  description = "The tags to apply to the instance"
  type        = string
  default     = ""
}
