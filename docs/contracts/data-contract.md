# Контракты данных и API (проект)

## Сущности PostgreSQL

| Сущность | Основные поля | Связь / правило |
| --- | --- | --- |
| `devices` | `id`, `sn`, `model`, `warranty_until` | Уникальный SN |
| `tickets` | `id`, `device_id`, `client_code`, `created_at`, `warranty_flag`, `current_stage` | FK → devices |
| `stages` | `id`, `ticket_id`, `stage_name`, `start_ts`, `end_ts` | FK → tickets; start_ts < end_ts |
| `import_log` | `id`, `batch_code`, `created_at`, `accepted_count`, `rejected_count`, `errors` | Непосредственно фиксирует загрузки |
| `sla_snapshots` | `ticket_id`, `cycle_hours`, `breach_sla`, `calculated_at` | Последний подтверждённый расчёт SLA |

## Формула гарантийности

`warranty_flag = (tickets.created_at::date <= devices.warranty_until)` для корректных заполненных данных. При отсутствующем SN или дате валидация возвращает ошибку, запись не считается автоматически гарантийной.

## REST-контракт (цель MVP)

- `POST /api/v1/tickets` — регистрация, только приёмщик.
- `PATCH /api/v1/tickets/{id}/stages` — переходы этапов, только инженер/уполномоченный сотрудник.
- `GET /api/v1/reports/timing` — KPI, фильтры, роль руководителя.
- `GET /api/v1/tickets/{id}/status?sn=...` — публичный статус при совпадении SN с тикетом; в ответе нет внутренних заметок. Для боевой системы потребуется дополнительное управление доступом и ограничение запросов.

Формат времени — ISO-8601 с часовым поясом; CSV T1/T2 использует UTF-8 и заголовки колонок. Контракт приведён для проектирования: здесь нет утверждения о готовом работающем API.
