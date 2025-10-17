include { path = find_in_parent_folders() }

terraform {
  source = "../../../modules/compute-vm"
}

inputs = {
  project        = local.project
  region         = local.region
  zone           = "us-central1-b"
  name           = "dev-jenkins"
  subnet_cidr    = "10.11.1.0/24"
  machine_type   = "e2-medium"
  startup_script = "startup-jenkins.sh"
}
