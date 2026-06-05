resource "yandex_compute_instance" "vm" {
  name        = var.vm_name
  platform_id = var.platform_id
  zone        = var.zone

  resources {
    cores  = var.cores
    memory = var.memory
  }

  boot_disk {
    initialize_params {
      image_id = var.image_id
      size     = var.boot_disk_size
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.enable_nat
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
  }
}

resource "yandex_compute_disk" "attached" {
  name = "${var.vm_name}-data"
  type = var.disk_type
  zone = var.zone
  size = var.disk_size
}

resource "yandex_compute_disk_attachment" "attached" {
  disk_id     = yandex_compute_disk.attached.id
  instance_id = yandex_compute_instance.vm.id
}
