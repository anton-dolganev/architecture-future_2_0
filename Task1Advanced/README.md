# Задание 1. Модульная инфраструктура для нескольких сред

## Структура проекта

```
Task1Advanced/
├── modules/
│   └── vm/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── envs/
│   ├── dev/
│   ├── stage/
│   └── prod/
└── README.md
```

## Модуль vm

Модуль создаёт:

- виртуальную машину с заданными CPU и RAM;
- сетевой интерфейс в указанной подсети;
- отдельный диск и подключает его к ВМ.

Внутри модуля нет захардкоженных значений окружений. Все параметры передаются через переменные.

### Входные параметры

| Параметр | Тип | Описание | Обязательный |
|----------|-----|----------|--------------|
| `vm_name` | string | Имя виртуальной машины | да |
| `zone` | string | Зона доступности | да |
| `cores` | number | Количество ядер процессора | да |
| `memory` | number | Объём RAM в ГБ | да |
| `subnet_id` | string | ID подсети | да |
| `ssh_public_key` | string | Публичный SSH-ключ | да |
| `image_id` | string | ID образа ОС | да |
| `disk_size` | number | Размер подключаемого диска в ГБ | да |
| `boot_disk_size` | number | Размер загрузочного диска в ГБ | нет (10) |
| `disk_type` | string | Тип диска | нет (network-hdd) |
| `platform_id` | string | Платформа ВМ | нет (standard-v3) |
| `enable_nat` | bool | Публичный IP через NAT | нет (true) |
| `ssh_user` | string | Пользователь SSH | нет (ubuntu) |

### Выходные параметры

| Output | Описание |
|--------|----------|
| `vm_id` | ID виртуальной машины |
| `vm_name` | Имя виртуальной машины |
| `internal_ip` | Внутренний IP-адрес |
| `external_ip` | Внешний IP-адрес (если включён NAT) |
| `fqdn` | FQDN виртуальной машины |
| `attached_disk_id` | ID подключаемого диска |
| `attached_disk_name` | Имя подключаемого диска |

## Окружения

Каждое окружение находится в отдельной директории и использует свой `.tfvars`:

| Окружение | cores | memory (ГБ) | disk_size (ГБ) | disk_type | enable_nat |
|-----------|-------|-------------|----------------|-----------|------------|
| dev | 2 | 4 | 20 | network-hdd | true |
| stage | 4 | 8 | 50 | network-ssd | true |
| prod | 8 | 16 | 100 | network-ssd | false |

Перед запуском замените placeholder-значения в `.tfvars` на реальные:

- `folder_id` - ID каталога Yandex Cloud;
- `subnet_id` - ID подсети;
- `image_id` - ID образа Ubuntu;
- `ssh_public_key` - ваш публичный SSH-ключ.

## Запуск

### Предварительные требования

- Terraform >= 1.5.0
- Настроенный доступ к Yandex Cloud (переменные `YC_TOKEN` или `YC_SERVICE_ACCOUNT_KEY_FILE`)

### Dev

```bash
cd envs/dev
terraform init
terraform plan -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars
```

### Stage

```bash
cd envs/stage
terraform init
terraform plan -var-file=stage.tfvars
terraform apply -var-file=stage.tfvars
```

### Prod

```bash
cd envs/prod
terraform init
terraform plan -var-file=prod.tfvars
terraform apply -var-file=prod.tfvars
```

### Удаление ресурсов

```bash
terraform destroy -var-file=<env>.tfvars
```

## Пример вывода после apply

```
vm_id            = "fhm..."
vm_name          = "future-dev-vm"
internal_ip      = "10.0.1.5"
external_ip      = "51.250..."
attached_disk_id = "fhmp..."
```
