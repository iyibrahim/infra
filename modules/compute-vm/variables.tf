variable "project" { type = string }
variable "region" { type = string }
variable "zone" { type = string }
variable "name" { type = string }
variable "machine_type" { type = string, default = "e2-medium" }
variable "instance_image" { type = string, default = "debian-cloud/debian-11" }
variable "subnet_cidr" { type = string, default = "10.5.0.0/24" }
variable "startup_script" { type = string } # filename from files/
