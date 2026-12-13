variable "instance_type" {
  default = "t2.micro"
}

variable "key_name" {
  description = "Existing AWS Key Pair Name"
  default     = "myfirst-ec2key" # <-- your existing key
}

variable "ami_id" {
  description = "AMI ID for EC2"
  default     = "ami-0c668f0b536d0d0af" # Amazon Linux 2 in ap-south-1

}

variable "ssh_cidr" {
  description = "Trusted public IPv4 CIDR allowed to connect to the EC2 instance over SSH (prefer your public IP /32)."
  type        = string
}
