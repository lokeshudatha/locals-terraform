resource "google_compute_instance" "local-vm" {
  for_each = local.instances
  name = each.key
  zone = each.value.zone
  machine_type = each.value.machine_type
  boot_disk {
    initialize_params {
      image = "debian-12"
    }
  }
  network_interface {
    network = "default"
    access_config {      
    }
  }
}



locals {
  instances = {
    jenkins-master = {
      zone = "us-central1-a"
      machine_type = "e2-medium"
    }
    jenkins-slave = {
      zone = "us-central1-f"
      machine_type = "e2-micro"
    }
  }
}

# variable "set" {
#   type = set(object({
#     name = string
#     zone = string
#     machine_type = string
#   }))
#   default = [ {
#     name = "udatha-vm"
#     zone = "us-central1-a"
#     machine_type = "e2-medium"
#   }, {
#     name = "lokesh-vm"
#     zone = "us-central1-b"
#     machine_type = "e2-micro"
#   }, {
#     name = "loki-vm"
#     zone = "us-central1-c"
#     machine_type = "e2-small"
#   } ]
# }