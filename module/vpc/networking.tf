resource "google_compute_network" "vpc_network" {
name = "${var.name}"
}


resource "google_compute_subnetwork" "public-subnetwork" {
name = "${var.subnet_name}"
ip_cidr_range = "${var.ip_cidr_range}"
region = "${var.region}"
network = "${var.network}"
}




/* 
terraform-network
terraform-subnetwork
10.2.0.0/16
us-central1
google_compute_network.vpc_network.name
*/
