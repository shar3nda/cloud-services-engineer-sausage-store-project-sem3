output "folder_id" {
  value = var.folder_id
}

output "vm_dev_name" {
  value = yandex_compute_instance.vm_dev.name
}

output "vm_dev_address" {
  value = yandex_compute_instance.vm_dev.network_interface.0.nat_ip_address
}

output "vm_prod_name" {
  value = yandex_compute_instance.vm_prod.name
}

output "vm_prod_address" {
  value = yandex_compute_instance.vm_prod.network_interface.0.nat_ip_address
}
