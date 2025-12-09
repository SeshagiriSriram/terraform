terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>4"
    }
  }
}

provider "aws" {
  profile = "default"
  region  = "ap-south-1"
  //access_key = 
  // secret_key = 

  //set AWS_ACCESS_KEY_ID=Your_Access_Key
  //set AWS_SECRET_ACCESS_KEY=Your_Secred_Access_Key
  // set AWS_DEFAULT_REGION=Your_AWS_Region  
}