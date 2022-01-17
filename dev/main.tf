provider "google" {
credentials = file("tf.json")
project = "grounded-cider-337408"
}


module "my_vpc" {
    source = "../module/vpc"
    region = "us-central1"
    name = "terraform-network"
    subnet_name = "terraform-subnetwork"
    ip_cidr_range = "10.2.0.0/16"
    network = "${module.my_vpc.network}"
   
}

module "my_compute" {
    source = "../module/compute_engine"
    compute_name = "app-server"
    instance_type = "f1-micro"
    count_compute = 1
    zone = "us-central1-a"
    image = "debian-cloud/debian-9"
    subnetwork = "${module.my_vpc.subnetwork}"

    
}




