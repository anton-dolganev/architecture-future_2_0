# Задание 2. CI/CD и удалённое хранение состояния

## Структура проекта

```
Task2Advanced/
├── modules/vm/              # модуль ВМ (из Задания 1)
├── envs/
│   ├── dev/
│   │   ├── main.tf          # backend s3 + вызов модуля
│   │   ├── backend.hcl      # параметры remote state для dev
│   │   └── dev.tfvars
│   ├── stage/
│   └── prod/
├── scripts/
│   ├── init.sh
│   ├── plan.sh
│   └── apply.sh
├── .gitlab-ci.yml           # пайплайн GitLab CI/CD
├── .gitignore
└── README.md
```

В корне репозитория находится `.gitlab-ci.yml`, который подключает конфигурацию из `Task2Advanced/.gitlab-ci.yml`.

## Remote backend (S3)

State хранится в Yandex Object Storage. Локальные файлы `*.tfstate` исключены через `.gitignore`.

Каждое окружение использует отдельный ключ в одном bucket:

| Окружение | Ключ state |
|-----------|------------|
| dev | `dev/terraform.tfstate` |
| stage | `stage/terraform.tfstate` |
| prod | `prod/terraform.tfstate` |

Параметры backend задаются в `backend.hcl` и передаются при init:

```bash
terraform init -backend-config=backend.hcl
```

### Подготовка bucket

1. Создайте bucket в Yandex Object Storage, например `future-terraform-state`.
2. Создайте статический ключ доступа сервисного аккаунта с правами на запись в bucket.
3. Замените имя bucket в `envs/*/backend.hcl`, если используете другое.

### Переменные окружения для backend

Yandex Object Storage совместим с S3 API. Для аутентификации используются переменные:

```bash
export AWS_ACCESS_KEY_ID="<идентификатор_ключа>"
export AWS_SECRET_ACCESS_KEY="<секрет_ключа>"
export YC_TOKEN="<oauth_или_iam_токен>"
```

## Скрипты

Все скрипты принимают имя окружения: `dev`, `stage` или `prod`.

### init.sh

Инициализирует Terraform и подключает remote backend.

```bash
./scripts/init.sh dev
```

Внутри выполняется:

```bash
cd envs/dev
terraform init -backend-config=backend.hcl -reconfigure
```

### plan.sh

Создаёт план изменений и сохраняет его в файл `tfplan`.

```bash
./scripts/plan.sh stage
```

Внутри выполняется:

```bash
cd envs/stage
terraform init -backend-config=backend.hcl -input=false
terraform plan -var-file=stage.tfvars -out=tfplan -input=false
```

### apply.sh

Применяет изменения. Если есть файл `tfplan`, использует его. Иначе выполняет apply с tfvars.

```bash
./scripts/apply.sh prod
```

Внутри выполняется:

```bash
cd envs/prod
terraform init -backend-config=backend.hcl -input=false
terraform apply -input=false tfplan
```

Перед запуском сделайте скрипты исполняемыми:

```bash
chmod +x scripts/*.sh
```

## CI/CD (GitLab CI)

### Триггеры

| Событие | Действие |
|---------|----------|
| Merge Request с изменениями в `Task2Advanced/**` | `terraform init` + `terraform plan` для dev, stage, prod |
| Run pipeline (web) | plan для всех окружений + ручной apply |

### Этапы пайплайна

1. **plan** (stage plan) - init и plan для каждого окружения, артефакт `tfplan`.
2. **apply** (stage apply) - ручной запуск apply для выбранного окружения.

Apply не запускается автоматически. Jobs `apply:*` имеют `when: manual` и доступны только при ручном запуске пайплайна.

### Jobs

| Job | Окружение | Описание |
|-----|-----------|----------|
| `plan:dev` | dev | init + plan |
| `plan:stage` | stage | init + plan |
| `plan:prod` | prod | init + plan |
| `apply:dev` | dev | ручной apply после plan:dev |
| `apply:stage` | stage | ручной apply после plan:stage |
| `apply:prod` | prod | ручной apply после plan:prod |

### Настройка переменных CI/CD

В Settings - CI/CD - Variables добавьте:

| Переменная | Назначение | Флаги |
|------------|------------|-------|
| `YC_TOKEN` | доступ к Yandex Cloud API | Masked |
| `YC_S3_ACCESS_KEY` | ключ для Object Storage (S3 API) | Masked |
| `YC_S3_SECRET_KEY` | секрет ключа Object Storage | Masked, Protected |

Параметры инфраструктуры (`folder_id`, `subnet_id`, `ssh_public_key` и др.) задаются в `.tfvars` файлах окружений. Секреты в репозиторий не коммитятся.

### Настройка approval для apply

В Settings - CI/CD - Environments создайте окружения `dev`, `stage`, `prod`:

- **dev** - без обязательного approval.
- **stage** - required approval (1 approver).
- **prod** - required approval (2 approvers).

Jobs `apply:*` используют `environment: $ENV`, поэтому GitLab запросит подтверждение согласно правилам окружения.

### Ручной запуск apply

1. Откройте CI/CD - Pipelines - Run pipeline.
2. Выберите ветку.
3. Дождитесь завершения jobs `plan:*`.
4. Нажмите Play на нужном job `apply:dev`, `apply:stage` или `apply:prod`.
5. Подтвердите approval, если настроен для окружения.

### Plan в Merge Request

При создании MR с изменениями в `Task2Advanced/` автоматически запускаются jobs `plan:dev`, `plan:stage`, `plan:prod`. Результат plan можно проверить в логах job до merge.

## Локальный запуск (пример для dev)

```bash
export AWS_ACCESS_KEY_ID="..."
export AWS_SECRET_ACCESS_KEY="..."
export YC_TOKEN="..."

# отредактируйте envs/dev/dev.tfvars

./scripts/init.sh dev
./scripts/plan.sh dev
./scripts/apply.sh dev
```
