terraform {
  backend "gcs" {
    bucket = var.bucket
    prefix = "dguptmod"
  }
}
