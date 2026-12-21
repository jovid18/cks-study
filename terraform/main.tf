# 강의 VM 2대. 설정 근거는 ../vm-settings.md
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

variable "project" {
  default = "cks-study-12220147"
}

variable "zone" {
  default = "asia-northeast3-a"
}

provider "google" {
  project = var.project
  zone    = var.zone
}

resource "google_compute_instance" "node" {
  for_each     = toset(["cks-master", "cks-worker"])
  name         = each.key
  machine_type = "e2-medium"

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
      size  = 50
      type  = "pd-standard"
    }
  }

  network_interface {
    network = "default"
    access_config {} # 임시 외부 IP
  }

  # 콘솔의 "Allow default access"와 같은 범위
  service_account {
    scopes = ["storage-ro", "logging-write", "monitoring-write", "service-control", "service-management", "trace"]
  }
}

output "external_ips" {
  value = { for k, v in google_compute_instance.node : k => v.network_interface[0].access_config[0].nat_ip }
}
