resource "google_storage_bucket" "tfstate" {
  name     = var.bucket_name
  location = var.region
  force_destroy = true
  uniform_bucket_level_access = true
}

resource "google_storage_bucket_iam_binding" "binding" {
  bucket = google_storage_bucket.tfstate.name
  role   = "roles/storage.objectAdmin"
  members = var.members
}
