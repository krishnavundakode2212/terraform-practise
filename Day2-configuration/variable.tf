variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"  
  
}
variable "tag" {
  description = "The AWS region to create resources in"
  type        = string
  default     = "krishna"
}