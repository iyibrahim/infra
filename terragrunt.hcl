locals {
  project = "dnstest-475317"   # change this before running
  region  = "us-central1"
  backend_bucket_name = "my-tfstate-dnstest-475317" # change to globally unique name
}

remote_state {
  backend = "gcs"
  config = {
    bucket = local.backend_bucket_name
    prefix = "terraform/state"
  }
}