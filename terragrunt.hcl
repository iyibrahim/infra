locals {
  project = "my-gcp-project-id"   # change this before running
  region  = "us-central1"
  backend_bucket_name = "my-tfstate-bucket-unique-12345" # change to globally unique name
}

remote_state {
  backend = "gcs"
  config = {
    bucket = local.backend_bucket_name
    prefix = "terraform/state"
  }
}