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
  description = "Идентификатор подсети для сетевого интерфейса ВМ"
  type        = string
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ для доступа к ВМ"
  type        = string
}

variable "image_id" {
  description = "Идентификатор образа операционной системы"
  type        = string
}

variable "boot_disk_size" {
  description = "Размер загрузочного диска в гигабайтах"
  type        = number
  default     = 10
}

variable "disk_size" {
  description = "Размер подключаемого диска в гигабайтах"
  type        = number
}

variable "disk_type" {
  description = "Тип подключаемого диска"
  type        = string
  default     = "network-hdd"
}

variable "platform_id" {
  description = "Идентификатор платформы виртуальной машины"
  type        = string
  default     = "standard-v3"
}

variable "enable_nat" {
  description = "Включить публичный IP-адрес через NAT"
  type        = bool
  default     = true
}

variable "ssh_user" {
  description = "Имя пользователя для SSH-доступа"
  type        = string
  default     = "ubuntu"
}
