# Расширенный технический радар «Будущее 2.0»

Технологии и архитектурные паттерны целевого ландшафта. Статусы по модели ThoughtWorks: **Adopt**, **Trial**, **Assess**, **Hold**.

## Легенда статусов

| Статус | Значение |
|--------|----------|
| **Adopt** | Рекомендуется к широкому использованию |
| **Trial** | Пробное внедрение на пилоте |
| **Assess** | Изучение, ограниченное применение |
| **Hold** | Не расширять, планировать вывод |

---

## Архитектурные паттерны

| Паттерн | Статус | Обоснование |
|---------|--------|-------------|
| Сетевая модель данных (Data Mesh) | Adopt | Ключевая модель для доменных продуктов данных и витрины |
| Событийная архитектура (Event-Driven Architecture) | Adopt | Целевая интеграция доменов через шину событий |
| BI-самообслуживание (Self-service BI) | Adopt | Портал отчётности для бизнес-пользователей |
| Предметно-ориентированное проектирование (DDD) | Adopt | Границы доменов из задания 4 |
| Антикоррупционный слой (ACL) | Adopt | Миграция от DWH и Camel без единовременного перехода |
| Потоковая обработка (Stream Processing) | Trial | Пилот потоковых витрин на этапе 2 |
| Data Fabric | Assess | Рассматривается для federated query поверх доменов |
| Монолитный ETL в DWH | Hold | Источник проблем, только поддержка legacy |
| Синхронная интеграция через ESB | Hold | Camel только как мост совместимости |
| Data Lake без доменного ownership | Hold | Не решает проблему time-to-market |

---

## Платформа и инфраструктураK

| Технология | Статус | Обоснование |
|------------|--------|-------------|
| Облако (Yandex Cloud) | Adopt | Целевая инфраструктура, multi-region |
| Kubernetes | Adopt | Оркестрация доменных сервисов |
| Terraform | Adopt | IaC, задания 1-2 |
| GitLab CI/CD | Adopt | Автоматизация деплоя |
| Object Storage (S3-совместимое) | Adopt | Remote state, data lake |
| On-premise серверы | Hold | Вывод по мере миграции |
| SQL Server 2008 | Hold | Legacy DWH, decommission |
| PowerBuilder | Hold | Legacy UI клиник |

---

## Данные и интеграция

| Технология | Статус | Обоснование |
|------------|--------|-------------|
| Apache Kafka | Adopt | Шина событий, ядро платформы |
| Schema Registry (Apicurio) | Trial | Пилот на этапе 1, затем Adopt |
| Apache Flink | Trial | Потоковые агрегации, витрины |
| Apache Camel | Hold | Только мост совместимости |
| Trino / Presto | Trial | Federated query для портала |
| Airflow / dbt | Trial | Пакетная загрузка на переходный период |
| Debezium (CDC) | Assess | Миграция данных из legacy DWH |
| OpenLineage | Trial | Lineage для каталога данных |
| Data Catalog | Adopt | Метаданные и discovery для витрины |

---

## Аналитика и BI

| Технология | Статус | Обоснование |
|------------|--------|-------------|
| Портал самообслуживания (custom) | Adopt | Целевая витрина данных |
| Power BI | Assess | Сохранить для переходного периода, постепенный вывод |
| Lakehouse (Iceberg / Delta) | Trial | Хранение продуктов данных по доменам |
| Excel-отчёты поверх DWH | Hold | Замена порталом |

---

## Прикладные системы

| Технология | Статус | Обоснование |
|------------|--------|-------------|
| Golang / Java (финтех) | Adopt | Существующий стек, событийные сервисы |
| Python (ИИ) | Adopt | ИИ-сервисы, ML pipeline |
| Keycloak / IAM | Adopt | Единая аутентификация, RBAC |
| Prometheus + Grafana | Adopt | Наблюдаемость платформы |

---

## Безопасность и compliance

| Технология / практика | Статус | Обоснование |
|-----------------------|--------|-------------|
| Шифрование при хранении и передаче | Adopt | Мед и фин данные, 152-ФЗ, PCI DSS |
| Локализация данных по регионам | Adopt | Выход в 2-3 региона |
| Маскирование данных в конвейере | Adopt | Запрет персональных медданных в витрине |
| SIEM / аудит доступа | Trial | Этап 2-3 |

---

## Визуализация радара

### Adopt — используем как стандарт

**Паттерны:** Data Mesh, событийная архитектура, BI-самообслуживание, DDD, антикоррупционный слой.

**Технологии:** Kafka, облако Yandex Cloud, Kubernetes, Terraform, GitLab CI/CD, каталог данных, Keycloak, Prometheus/Grafana, Golang/Java/Python в доменных сервисах.

### Trial — проверяем на пилоте и первых доменах

Flink, Trino, Schema Registry, Airflow/dbt, Lakehouse (Iceberg), OpenLineage, SIEM.

На этом этапе они уже в коде и инфраструктуре, но ещё не объявлены «единственным правильным» способом для всей компании.

### Assess — смотрим, но не разворачиваем повсеместно

Power BI (пока живёт параллельно с порталом), Debezium для CDC из DWH, Data Fabric как идея федеративного доступа к данным.

Решение по каждой позиции — после пилота: либо переход в Trial/Adopt, либо в Hold.

### Hold — не расширяем, планируем вывод

SQL Server 2008, PowerBuilder, Apache Camel как шина, on-premise железо, монолитный ETL в DWH, Excel-отчёты поверх DWH.

Эти компоненты остаются только там, где без них пока нельзя обойтись.


```mermaid
flowchart TB
  subgraph adopt [Adopt]
    A1[Data Mesh]
    A2[Kafka + Cloud]
    A3[Портал самообслуживания]
  end

  subgraph trial [Trial]
    T1[Flink]
    T2[Schema Registry]
    T3[Trino]
  end

  subgraph assess [Assess]
    S1[Power BI]
    S2[Debezium]
  end

  subgraph hold [Hold]
    H1[SQL Server 2008]
    H2[Camel ESB]
    H3[PowerBuilder]
  end

  adopt --> trial
  trial --> assess
  hold -.->|миграция| adopt
```

---

## Динамика статусов по этапам

| Технология / паттерн | Этап 1 (0-6 мес.) | Этап 2 (6-18 мес.) | Этап 3 (18-36 мес.) |
|----------------------|-------------------|--------------------|--------------------|
| Kafka | Trial -> Adopt | Adopt | Adopt |
| Schema Registry | Trial | Adopt | Adopt |
| Flink | Assess -> Trial | Trial -> Adopt | Adopt |
| SQL Server 2008 | Hold | Hold (сокращение) | Hold (вывод из эксплуатации) |
| Camel | Hold | Hold (ACL) | Hold (вывод) |
| Data Mesh | Trial | Adopt | Adopt |
| Power BI | Assess | Assess -> Hold | Hold |
