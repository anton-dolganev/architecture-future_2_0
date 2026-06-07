terraform {
  required_version = ">= 1.5.0"

  backend "s3" {}

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.130"
    }
  }
}

provider "yandex" {
  folder_id = var.folder_id
  zone      = var.zone
}

module "vm" {
  source = "../../modules/vm"

  vm_name        = var.vm_name
  zone           = var.zone
  cores          = var.cores
  memory         = var.memory
  subnet_id      = var.subnet_id
  ssh_public_key = var.ssh_public_key
  image_id       = var.image_id
  boot_disk_size = var.boot_disk_size
  disk_size      = var.disk_size
  disk_type      = var.disk_type
  platform_id    = var.platform_id
  enable_nat     = var.enable_nat
  ssh_user       = var.ssh_user
}
