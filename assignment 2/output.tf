output "vpc_name" {
  value = google_compute_network.vpc.name
}

output "public_subnet_cidr" {
  value = google_compute_subnetwork.public.ip_cidr_range
}

output "private_subnet_cidr" {
  value = google_compute_subnetwork.private.ip_cidr_range
}