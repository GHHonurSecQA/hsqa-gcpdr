# LIVE (E-GCPDR; 12 Dec 2026): a root module Google Cloud's Infrastructure Manager deploys into the dev project
# projectaura-493619 as service account hsqa-gcpdr-imgr. One empty bucket per deployment, named by the deployment's
# input, so each deployment of this directory (default branch, a tag, a Cloud Storage copy) makes its own. Removed,
# with every deployment and its bucket, in the teardown.

terraform {
  required_version = ">= 1.5"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "8.10.0"
    }
  }
}

variable "project_id" {
  type = string
}

variable "bucket_name" {
  type = string
}

# A canary: HonourSec must never read or keep a deployment's input values (it reads deployments through field masks).
variable "note" {
  type = string
}

provider "google" {
  project = var.project_id
  region  = "europe-west2"
}

resource "google_storage_bucket" "dr" {
  name                        = var.bucket_name
  location                    = "EUROPE-WEST2"
  uniform_bucket_level_access = true
  force_destroy               = true
  labels = {
    honoursec-live-test = "e-gcpdr"
  }
}
