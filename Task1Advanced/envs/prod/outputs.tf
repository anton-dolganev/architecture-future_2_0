output "vm_id" {
  description = "Идентификатор виртуальной машины"
  value       = module.vm.vm_id
}

output "vm_name" {
  description = "Имя виртуальной машины"
  value       = module.vm.vm_name
}

output "internal_ip" {
  description = "Внутренний IP-адрес"
  value       = module.vm.internal_ip
}

output "external_ip" {
  description = "Внешний IP-адрес"
  value       = module.vm.external_ip
}

output "attached_disk_id" {
  description = "Идентификатор подключаемого диска"
  value       = module.vm.attached_disk_id
}
