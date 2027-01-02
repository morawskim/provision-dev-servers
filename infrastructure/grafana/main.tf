terraform {
  required_providers {
    grafana = {
      source = "grafana/grafana"
      version = "~> 1.43"
    }
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.0"
    }
  }
  encryption {
    method "unencrypted" "migrate" {}
    key_provider "pbkdf2" "mykey" {
      passphrase = var.passphrase
    }

    method "aes_gcm" "new_method" {
      keys = key_provider.pbkdf2.mykey
    }

    state {
      method = method.aes_gcm.new_method
      enforced = true
      # fallback {
      #   method = method.unencrypted.migrate
      # }
    }
  }
}

provider "grafana" {
  url  = "https://morawskim.grafana.net"
}

provider "aws" {
  region = "eu-central-1"
}


data "grafana_cloud_stack" "morawskim" {
  slug = "morawskim"
}

locals {
  prometheus_uid = "grafanacloud-prom"
}

resource "grafana_folder" "projects" {
  title = "Projects"
}

resource "grafana_folder" "saas" {
  title = "SaaS"
}

variable "passphrase" {
  type = string
  sensitive = true
}
