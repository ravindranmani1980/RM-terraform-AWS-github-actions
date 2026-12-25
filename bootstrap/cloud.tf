terraform {
  required_version = "~> 1.11"

  cloud {
    organization = "maniq"

    workspaces {
      name = "aws-demo"
    }
  }
}