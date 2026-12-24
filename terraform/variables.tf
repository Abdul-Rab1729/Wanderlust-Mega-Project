variable "aws_region" {
  description = "AWS region where resources will be provisioned"
  default     = "ap-south-2"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  default     = "ami-064bdbef84ba64db6"
  type        = string
}

variable "instance_type" {
  description = "Instance type for the EC2 instance"
  default     = "c7i-flex.large"
  type        = string
}

variable "ec2_root_storage_size" {
  description = "Default root storage size"
  default     = 30
  type        = number
}
