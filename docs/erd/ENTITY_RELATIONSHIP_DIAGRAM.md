# CITY PROBLEM RADAR - Entity Relationship Diagram

## 1. City, Department and Complaint Relationships

```mermaid
erDiagram
    CITIES ||--o{ DEPARTMENTS : contains
    CITIES ||--o{ COMPLAINTS : receives

    CITIES {
        INT city_id PK
        VARCHAR city_name
        VARCHAR state
    }

    DEPARTMENTS {
        INT department_id PK
        INT city_id FK
        VARCHAR department_name
    }

    COMPLAINTS {
        BIGINT complaint_id PK
        INT city_id FK
        VARCHAR title
        TEXT description
        DATETIME submitted_at
    }

    COMPLAINT_CATEGORIES ||--o{ COMPLAINTS : classifies

    COMPLAINT_CATEGORIES {
        INT complaint_category_id PK
        VARCHAR category_name
        VARCHAR description
    }

    COMPLAINT_STATUSES ||--o{ COMPLAINTS : tracks

    COMPLAINT_STATUSES {
        INT status_id PK
        VARCHAR status_name
        VARCHAR description
    }

    COMPLAINTS ||--o{ COMPLAINT_STATUS_HISTORY : has

    COMPLAINT_STATUS_HISTORY {
        BIGINT history_id PK
        BIGINT complaint_id FK
        INT status_id FK
        INT changed_by_user_id FK
        DATETIME changed_at
    }

    COMPLAINT_STATUSES ||--o{ COMPLAINT_STATUS_HISTORY : records

    USERS ||--o{ COMPLAINT_STATUS_HISTORY : updates

    USERS {
        INT user_id PK
        VARCHAR full_name
        VARCHAR email_address
    }
```
