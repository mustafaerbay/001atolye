variable "tag" {
  type        = string
  description = "prefix for AWS resources"
  default     = "atolyeDemo"
}

variable "environment" {
  type        = string
  description = "prefix for AWS resources"
  default     = "demo"
}

variable "region" {
  type        = string
  description = "The AWS region to create resources in."
  default     = "us-west-2"
}

#network
variable "public_subnet_1_cidr" {
  description = "CIDR Block for Public Subnet 1"
  default     = "10.0.1.0/24"
}

variable "private_subnet_1_cidr" {
  description = "CIDR Block for Private Subnet 1"
  default     = "10.0.3.0/24"
}

variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
  default     = ["eu-central-1a", "eu-central-1b"]
}

# load balancer
variable "health_check_path" {
  description = "Health check path for the default target group"
  default     = "/"
}

#ec2 instance
variable "instance_type" {
  default = "t3.micro"
}

variable "instance_ami" {
  type        = string
  description = "Packer build ubuntu ami with nginx"
}

variable "ssh_pubkey_file" {
  description = "Path to an SSH public key"
  default     = "~/.ssh/id_rsa.pub"
}

variable "domain_name" {
  type    = string
  default = "bestseller"
}
