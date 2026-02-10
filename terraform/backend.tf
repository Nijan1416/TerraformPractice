terraform {
  backend "s3" {
    bucket = "terraform-state-nijan"
    key    = "terraform/state"
    region = "ap-south-1"
    # New S3 Native locking
    use_lockfile = true
  }
}