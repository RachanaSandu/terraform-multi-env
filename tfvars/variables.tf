variable "project" {
  default = "roboshop"
}

variable "environment" {

}

variable "common_tags" {
  default = {
    Project   = "roboshop"
    Terraform = "true"
  }
}

variable "sg_name" {
  default = "allow-all"
}

variable "sg_description" {
  default = "allowing all ports from all IP"
}

variable "instances" {
  default = ["mongodb", "redis"]
}

variable "from_port" {
  default = 0
}

variable "to_port" {
  default = 0
}

variable "cidr_blocks" {
  default = ["0.0.0.0/0"]
}

variable "ami_id" {
  type        = string
  default     = "ami-0220d79f3f480ecf5"
  description = "AMI ID of joindevops RHEL9"
}

variable "instance_type" {

}



# ADVANTAGES: easily uses different variable values for different environments.
# DISADVANTAGES: requires maintaining separate variable files. 


