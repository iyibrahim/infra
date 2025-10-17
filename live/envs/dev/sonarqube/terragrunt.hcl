include { path = find_in_parent_folders() }

terraform {
  source = "../../../modules/compute-vm"
}

inputs = {
  project        = local.project
  region         = local.region
  zone           = "us-central1-c"
  name           = "dev-sonarqube"
  subnet_cidr    = "10.12.1.0/24"
  machine_type   = "e2-standard-2"
  startup_script = "startup-sonarqube.sh"
}
