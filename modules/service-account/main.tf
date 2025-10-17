resource "google_service_account" "ci" {
  account_id   = var.account_id
  display_name = var.display_name
}

resource "google_project_iam_member" "sa_storage_admin" {
  project = var.project
  role    = "roles/storage.admin"
  member  = "serviceAccount:${google_service_account.ci.email}"
}

# create key
resource "google_service_account_key" "key" {
  service_account_id = google_service_account.ci.name
  keepers = {
    created = timestamp()
  }
}

# optionally upload key to GCS (used by VMs for bootstrap)
resource "google_storage_bucket_object" "sa_key" {
  name   = "${var.account_id}-sa-key.json"
  bucket = var.key_bucket
  content = google_service_account_key.key.private_key
  depends_on = [google_storage_bucket_object_acl.acl]
}

resource "google_storage_bucket_object_acl" "acl" {
  bucket = var.key_bucket
  object = google_storage_bucket_object.sa_key.name
  role_entity = ["READER:allUsers"] # **do not use in prod** - used for demo convenience or adjust to project service account
  # In production remove this ACL and control access via IAM.
}
