# СервисТрек — кейс №17: артефакты

**Документы:** проектная редакция от 17.11.2026.  
**Цель:** MVP v1.0 до **29.12.2026**, 30.12 — резерв.  
**Состав:** R1 тимлид + аналитик; R2 фронтенд; R3 бэкенд; R4 тестировщик + проектировщик БД — **ровно четыре участника**.  
**Технологии:** Web UI, Python/FastAPI, **PostgreSQL** (единственная база данных).  
**KPI:** медиана цикла ≤72 ч; нарушения SLA ≤5%; точность гарантийности ~97% (целевой диапазон 96–98%, порог приёмки 96%); отчёт по ≥500 тикетам ≤2 с.

## Структура комплекта

- [`TEAM.md`](TEAM.md) — роли и две RACI-матрицы.
- [`docs/01-charter.md`](docs/01-charter.md) — карточка проекта, границы и устав.
- [`docs/02-requirements.md`](docs/02-requirements.md) — MoSCoW и сценарии.
- [`docs/03-market-and-users.md`](docs/03-market-and-users.md) — рынок, сравнение, пользователи, Vision.
- [`docs/04-progress.md`](docs/04-progress.md) — решения, поручения, изменения и контроль.
- [`docs/05-c4-context.md`](docs/05-c4-context.md) — детальная C4 L1.
- [`docs/06-c4-containers-and-wbs.md`](docs/06-c4-containers-and-wbs.md) — C4 L2, WBS и риски.
- [`docs/07-c4-components-and-tasks.md`](docs/07-c4-components-and-tasks.md) — C4 L3 и 22 задачи.
- [`docs/08-calendar-and-capacity.md`](docs/08-calendar-and-capacity.md) — три итерации, критический путь, 97 часов.
- [`docs/09-traceability-and-acceptance.md`](docs/09-traceability-and-acceptance.md) — трассировка и приёмка.
- [`docs/adr/ADR-0003.md`](docs/adr/ADR-0003.md) — архитектурное решение.
- [`docs/contracts/data-contract.md`](docs/contracts/data-contract.md) — проект схем данных и API.
- [`database/schema.sql`](database/schema.sql) — проектируемая PostgreSQL DDL.
- [`data/sample/README.md`](data/sample/README.md) — требования к наборам T1/T2.
- [`tests/README.md`](tests/README.md) — T-01…T-11.
- [`docs/images`](docs/images) — C4 L1/L2/L3 в PNG, SVG и редактируемых `.dot`.

Все исходные плановые показатели считаются **критериями**, а не измеренными результатами реализованного продукта. Никаких дополнительных членов команды, внешних участников разработки или неописанных интеграций в плане нет.
