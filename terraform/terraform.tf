terraform {
  required_version = "~> 1.15.8"

  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "5.10.1"
    }
    authentik = {
      source  = "goauthentik/authentik"
      version = "2026.5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.9.0"
    }
  }

  backend "gcs" {
    bucket = "n3tuk-genuine-caiman-terraform-states"
    prefix = "github/n3tuk/infra-authentik"
  }
}

provider "vault" {}
provider "authentik" {}
