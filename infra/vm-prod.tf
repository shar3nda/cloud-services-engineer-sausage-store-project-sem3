resource "yandex_vpc_subnet" "subnet_prod" {
  name           = "${var.vpc_name}-subnet-prod"
  zone           = var.zone
  network_id     = yandex_vpc_network.infra_network.id
  v4_cidr_blocks  = [var.v4_cidr_block_prod]
}

resource "yandex_compute_instance" "vm_prod" {
  name     = var.vm_prod_name
  hostname = var.vm_prod_name
  zone     = var.zone
  platform_id = var.platform_id

  resources {
    cores  = var.cores
    memory = var.memory
  }

  boot_disk {
    initialize_params {
      type     = var.disk_type
      image_id = data.yandex_compute_image.image.id
      size     = var.disk_size
    }
  }

  network_interface {
    subnet_id            = yandex_vpc_subnet.subnet_prod.id
    nat                  = true
    security_group_ids   = [yandex_vpc_security_group.infra_sg.id]
  }

  metadata = {
    serial-port-enable = "1"
    user-data = templatefile("${path.module}/init/vm-install.yml",
    {
      SSH_KEY = var.ssh_public_key_prod
    })
  }
}