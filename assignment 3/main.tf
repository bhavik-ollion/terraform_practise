resource "google_service_account" "vm_sa" {
  account_id   = "vm-minimal-sa"
  display_name = "VM Minimal Service Account"
}

resource "google_compute_instance" "private_vm" {
  name         = "private-vm"
  machine_type = "e2-micro"
  zone         = "asia-southeast1-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.private.id
  }

  service_account {
    email  = google_service_account.vm_sa.email
    scopes = ["https://www.googleapis.com/auth/logging.write"]
  }

  metadata_startup_script = <<-EOF
    #!/bin/bash
    echo "VM Started Successfully" >> /var/log/startup-script.log
  EOF

  tags = ["private-vm"]
}
