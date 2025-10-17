include { path = find_in_parent_folders() }

terraform {
  source = "../../../modules/compute-vm"
}

inputs = {
  project        = local.project
  region         = local.region
  zone           = "us-central1-a"
  name           = "dev-web"
  subnet_cidr    = "10.10.1.0/24"
  machine_type   = "e2-micro"
  startup_script = "startup-web.sh"
}
