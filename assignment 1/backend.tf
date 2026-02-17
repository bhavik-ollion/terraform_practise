terraform {
  backend "gcs" {
    bucket  = "teraform-bucket-1"
    prefix  = "terraform/state"
  }
}
