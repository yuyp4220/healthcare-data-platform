terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = "healthcare-data-platform26"
  region  = "europe-west4"
}

resource "google_storage_bucket" "healthcare_bucket" {
  name     = "healthcare-data-platform-tf-yupa"
  location = "europe-west4"

  uniform_bucket_level_access = true
}

resource "google_bigquery_dataset" "healthcare_dataset" {
  dataset_id = "healthcare_warehouse_tf"
  location   = "europe-west4"
}