variable "region" {
  type        = string
  default     = "us-east-1"
  description = "The region where the infrastructure will be built."
}

variable "instance_type" {
	type        = string
	default     = "t2.micro"
	description = "The type of EC2 instance to use for the web server."	
}

variable "ami_id" {
	type        = string
	default     = "ami-0ec10929233384c7f"
	description = "The AMI ID to use for the EC2 instance."	
}

variable "vpc_cidr" {
	type        = string
	default     = "10.0.0.0/16"
	description = "The CIDR block for the VPC."	
}

variable "public_subnet_cidr" {
	type        = string
	default     = "10.0.0.0/24"
	description = "The CIDR block for the public subnet."	
}