terraform {
  required_version = "1.17.3"

  cloud {
    
    organization = "maniq"

    workspaces {
      name = "aws-demo"
    }
  }
}