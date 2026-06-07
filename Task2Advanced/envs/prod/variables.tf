variable "folder_id" {
  description = "Идентификатор каталога Yandex Cloud"
  type        = string
}

variable "vm_name" {
  description = "Имя виртуальной машины"
  type        = string
}

variable "zone" {
  description = "Зона доступности"
  type        = string
}

variable "cores" {
  description = "Количество ядер процессора"
  type        = number
}

variable "memory" {
  description = "Объём оперативной памяти в гигабайтах"
  type        = number
}

variable "subnet_id" {
  description = "Идентификатор подсети"
  type        = string
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ"
  type        = string
}

variable "image_id" {
  description = "Идентификатор образа ОС"
  type        = string
}

variable "boot_disk_size" {
  description = "Размер загрузочного диска в гигабайтах"
  type        = number
}

variable "disk_size" {
  description = "Размер подключаемого диска в гигабайтах"
  type        = number
}

variable "disk_type" {
  description = "Тип подключаемого диска"
  type        = string
}

variable "platform_id" {
  description = "Идентификатор платформы"
  type        = string
}

variable "enable_nat" {
  description = "Включить публичный IP-адрес"
  type        = bool
}

variable "ssh_user" {
  description = "Пользователь SSH"
  type        = string
}
