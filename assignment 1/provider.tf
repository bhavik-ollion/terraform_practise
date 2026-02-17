terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = "bhavik-nagre-1771307983"
  region  = "asia-southeast1"
  credentials = file("C:/Users/bhavi/OneDrive/Desktop/gcp-teraform-practise/bhavik_gcp_key.json")
}
