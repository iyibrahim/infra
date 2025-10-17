provider "google" {
  project = var.project
  region  = var.region
}

module "backend" {
  source = "../../modules/gcs-backend"
  bucket_name = var.backend_bucket_name
  region = var.region
  members = ["user:${var.operator_email}"]
}

module "sa" {
  source = "../../modules/service-account"
  project = var.project
  account_id = var.sa_account_id
  display_name = "ci-service-account"
  key_bucket = module.backend.bucket_name
}
