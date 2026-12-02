variable "aws_region" {
  description = "aws deployment region"
  type        = string
  default     = "us-east-1"
}


# --------------VPC-------------------

variable "project_name" {
  description = "project identifier"
  type        = string
  default     = "hajime-lab"

}

variable "vpc_cidr" {
  description = "VPC ipv4 CIDR block"
  type        = string
  default     = "10.0.0.0/16"

}

# -------------------VPC ENDS-------------
#--------------------SUBNETS STARTS-------

variable "availability_zones" {
  description = "Availability zones used by the VPC"
  type        = list(string)

  default = [
    "us-east-1a",
    "us-east-1b"
  ]
}


# ----------------------------------------------------------
# EC2 & DB
# ----------------------------------------------------------

variable "instance_type" {
  description = "EC2 instanc type"
  type        = string
  default     = "t3.micro"
}