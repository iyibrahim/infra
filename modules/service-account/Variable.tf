variable "project" { type = string }
variable "account_id" { type = string }
variable "display_name" { type = string, default = "CI Service Account" }
variable "key_bucket" { type = string } # bucket name to upload key
