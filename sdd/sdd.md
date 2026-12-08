# Описание дизайна программного обеспечения ClinicIS

Автор: Брель Р.А., гр. 434701

## История изменений
| Версия | Дата | Изменение |
|---|---|---|
| 0.1 | 03.12.2026 | Первая редакция |
| 0.2 | 03.12.2026 | Раунд 1: отложены F14, F16, F17, упрощён F03 |
| 0.3 | 03.12.2026 | Раунд 2: исключена печать талона, добавлен лист ожидания (DV-012) |
| 0.4 | 04.12.2026 | Добавлены модели поведения UML (DV-013 – DV-016) и ADR-0008 |
| 0.5    | 2026-12-07 | Добавлены статические диаграммы UML (классы, компоненты, развёртывание), решение 009 |

## 1 Введение
Документ описывает, как реализуются требования srs/ClinicIS/srs.md.

## 2 Обзор дизайна
Стейкхолдеры: Заказчик (сроки, стоимость), регистратор (скорость записи), врач (конфиденциальность), администратор и разработчик (сопровождение).
Стек: C++17, Qt 6, PostgreSQL 16.

## 3 Проектные представления

### DV-001. Контекст системы
- Viewpoint: Context
- Требования: REQ-FUNC-010, 013
- ADR: 0001

![DV-001](images/dv-001.png)

### DV-002. Слои и модули приложения
- Viewpoint: Composition
- Требования: REQ-FUNC-001 – 016
- ADR: 0001

![DV-002](images/dv-002.png)

### DV-003. Модель данных
- Viewpoint: Information
- Требования: REQ-FUNC-004, 005, 012
- ADR: 0002, 0003, 0004

![DV-003](images/dv-003.png)

### DV-004. Обмен приложения с БД
- Viewpoint: Interface
- Требования: REQ-FUNC-005, 007
- ADR: 0003

![DV-004](images/dv-004.png)

### DV-005. Обмен с SMTP-сервером
- Viewpoint: Interface
- Требования: REQ-FUNC-010
- ADR: 0006

![DV-005](images/dv-005.png)

### DV-006. Сценарий записи на приём
- Viewpoint: Interaction
- Требования: REQ-FUNC-005 – 007
- ADR: 0003

![DV-006](images/dv-006.png)

### DV-007. Состояния записи на приём
- Viewpoint: State Dynamics
- Требования: REQ-FUNC-008, 009
- ADR: —

![DV-007](images/dv-007.png)

### DV-008. Алгоритм подбора слотов
- Viewpoint: Algorithm
- Требования: REQ-FUNC-006
- ADR: —

![DV-008](images/dv-008.png)

### DV-009. Потоки приложения
- Viewpoint: Concurrency
- Требования: REQ-FUNC-010, REQ-PERF
- ADR: 0006

![DV-009](images/dv-009.png)

### DV-010. Развёртывание
- Viewpoint: Deployment
- Требования: REQ-SEC, REQ-REL
- ADR: 0001, 0002

![DV-010](images/dv-010.png)

### DV-011. Применённые паттерны
- Viewpoint: Patterns
- Требования: REQ-FUNC-001, 006
- ADR: 0001

![DV-011](images/dv-011.png)

### DV-012. Лист ожидания
- Viewpoint: Interaction
- Требования: REQ-FUNC-017
- ADR: 0007

![DV-012](images/dv-012.png)

### DV-013. Варианты использования
- Viewpoint: Context
- Требования: REQ-FUNC-001 – 012, 014, 016, 017
- ADR: 0004 – 0008

![DV-013](../uml/images/use-case.png)

### DV-014. Активность: запись на приём
- Viewpoint: Algorithm
- Требования: REQ-FUNC-005 – 007, 010, 017
- ADR: 0003, 0007, 0008

![DV-014](../uml/images/activity-booking.png)

### DV-015. Состояния: запись на приём
- Viewpoint: State Dynamics
- Требования: REQ-FUNC-008 – 010, 012, 017
- ADR: 0006 – 0008

![DV-015](../uml/images/state-appointment.png)

### DV-016. Последовательность: запись на приём
- Viewpoint: Interaction
- Требования: REQ-FUNC-005 – 007, 010
- ADR: 0001 – 0003, 0008

![DV-016](../uml/images/sequence-booking.png)

### DV-017. Классы: подсистема записи на приём
- Viewpoint: Logical / Class Structure
- Требования: REQ-FUNC-005 – 007, 010
- ADR: 0001, 0003, 0009

![DV-017](../uml/images/Prilozhenie_A_class.png)

### DV-018. Компоненты: подсистема записи на приём
- Viewpoint: Component Structure
- Требования: REQ-FUNC-005 – 007, 010
- ADR: 0001, 0003, 0009

![DV-018](../uml/images/Prilozhenie_B_component.png)

### DV-019. Развёртывание: артефакты и манифестация
- Viewpoint: Deployment / Physical Packaging
- Требования: REQ-FUNC-005 – 007, 010
- ADR: 0001, 0002, 0009

![DV-019](../uml/images/Prilozhenie_V_deployment.png)

## 4 Решения
| ADR | Решение |
|---|---|
| [0001](../adr/0001.md) | Двухзвенная архитектура без сервера приложений |
| [0002](../adr/0002.md) | PostgreSQL 16 для хранения данных |
| [0003](../adr/0003.md) | Запрет накладок ограничениями EXCLUDE |
| [0004](../adr/0004.md) | Роли БД и отдельная таблица заключений |
| [0005](../adr/0005.md) | Пароли в виде Argon2id |
| [0006](../adr/0006.md) | Напоминания в фоновом режиме на АРМ администратора |
| [0007](../adr/0007.md) | Лист ожидания отдельной таблицей |
| [0008](../adr/0008-uml-behavior-models.md) | Модели UML в формате draw.io |
| [0009](../adr/0009-uml-static-models.md) | Статические модели UML для подсистемы записи на приём |

## 5 Приоритеты функций
| ID | Feature | Priority | Чел.-дни |
|---|---|---|---|
| F01 | Database and data access | 10 | 8 |
| F02 | Login, roles and access log | 10 | 6 |
| F03 | Schedule view (day/week) | 10 | 7 |
| F04 | Doctor schedules, rooms, services | 10 | 8 |
| F05 | Patient search and card | 10 | 8 |
| F06 | Appointment booking | 10 | 8 |
| F07 | Conflict control | 10 | 6 |
| F08 | Nearest slot search | 10 | 6 |
| F09 | Cancel, reschedule, attendance | 20 | 5 |
| F10 | E-mail reminders | 20 | 8 |
| F11 | Visit history and doctor notes | 20 | 7 |
| F18 | Testing and release | 20 | 10 |
| F12 | Saved schedule filters | 30 | 3 |
| F14 | Load and no-show report | 50 | 6 |
| F15 | Connection settings | 30 | 3 |
| F16 | Backup and restore | 50 | 4 |
| F17 | Access log viewer | 50 | 4 |
| F19 | Waiting list | 20 | 12 |
| 009 | Статические модели UML (ADR-0009) | принято |


## 6 Ссылки
- [Глоссарий](../uml/glossary.md)
- [Дополнительные спецификации](../uml/supplementary-specification.md)
- [Модель вариантов использования](../uml/use-cases.md)
