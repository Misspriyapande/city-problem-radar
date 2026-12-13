# CITY PROBLEM RADAR - Entity Relationship Diagram

## Complete Entity Relationship Diagram

```mermaid
erDiagram
    CITIES ||--o{ DEPARTMENTS : contains
    CITIES ||--o{ COMPLAINTS : receives
    CITIES ||--o{ USER_CITIES : includes
    CITIES ||--o{ MAINTENANCE_SCHEDULES : manages
    ROLES ||--o{ USERS : assigned_to
    USERS ||--o{ USER_CITIES : associated_with
    PERMISSION_CATEGORIES ||--o{ PERMISSIONS : groups
    ROLES ||--o{ ROLE_PERMISSIONS : grants
    PERMISSIONS ||--o{ ROLE_PERMISSIONS : included_in
    COMPLAINT_CATEGORIES ||--o{ COMPLAINTS : classifies
    COMPLAINT_STATUSES ||--o{ COMPLAINTS : current_status
    USERS ||--o{ COMPLAINTS : submits
    COMPLAINTS ||--o{ COMPLAINT_STATUS_HISTORY : tracks
    COMPLAINT_STATUSES ||--o{ COMPLAINT_STATUS_HISTORY : records
    USERS o|--o{ COMPLAINT_STATUS_HISTORY : changes
    COMPLAINTS ||--o{ COMPLAINT_ATTACHMENTS : has
    USERS ||--o{ COMPLAINT_ATTACHMENTS : uploads
    COMPLAINTS ||--o{ COMPLAINT_ASSIGNMENTS : assigned_through
    DEPARTMENTS ||--o{ COMPLAINT_ASSIGNMENTS : handles
    USERS ||--o{ COMPLAINT_ASSIGNMENTS : assigns
    COMPLAINTS o|--o{ MAINTENANCE_SCHEDULES : related_to
    DEPARTMENTS ||--o{ MAINTENANCE_SCHEDULES : manages
    USERS ||--o{ NOTIFICATIONS : receives
    COMPLAINTS o|--o{ NOTIFICATIONS : related_to
    MAINTENANCE_SCHEDULES ||--o{ MAINTENANCE_SCHEDULE_HISTORY : tracks
    USERS o|--o{ MAINTENANCE_SCHEDULE_HISTORY : changes
    USERS o|--o{ AUDIT_LOGS : generates
    COMPLAINTS o|--o{ COMPLAINTS : duplicate_of

    CITIES {
        INT city_id PK
    }

    USERS {
        INT user_id PK
        INT role_id FK
    }

    ROLES {
        INT role_id PK
    }

    PERMISSION_CATEGORIES {
        INT category_id PK
    }

    PERMISSIONS {
        INT permission_id PK
        INT category_id FK
    }

    ROLE_PERMISSIONS {
        INT role_id PK, FK
        INT permission_id PK, FK
    }

    USER_CITIES {
        INT user_id PK, FK
        INT city_id PK, FK
    }

    COMPLAINT_CATEGORIES {
        INT complaint_category_id PK
    }

    DEPARTMENTS {
        INT department_id PK
        INT city_id FK
    }

    COMPLAINTS {
        BIGINT complaint_id PK
        INT user_id FK
        INT city_id FK
        INT complaint_category_id FK
        INT status_id FK
        BIGINT duplicate_of_complaint_id FK
    }

    COMPLAINT_STATUSES {
        INT status_id PK
    }

    COMPLAINT_STATUS_HISTORY {
        BIGINT history_id PK
        BIGINT complaint_id FK
        INT status_id FK
        INT changed_by_user_id FK
    }

    COMPLAINT_ATTACHMENTS {
        BIGINT attachment_id PK
        BIGINT complaint_id FK
        INT uploaded_by_user_id FK
    }

    MAINTENANCE_SCHEDULES {
        BIGINT schedule_id PK
        INT city_id FK
        INT department_id FK
        BIGINT complaint_id FK
    }

    COMPLAINT_ASSIGNMENTS {
        BIGINT assignment_id PK
        BIGINT complaint_id FK
        INT department_id FK
        INT assigned_by_user_id FK
    }

    NOTIFICATIONS {
        BIGINT notification_id PK
        INT user_id FK
        BIGINT complaint_id FK
    }

    MAINTENANCE_SCHEDULE_HISTORY {
        BIGINT history_id PK
        BIGINT schedule_id FK
        INT changed_by_user_id FK
    }

    AUDIT_LOGS {
        BIGINT audit_log_id PK
        INT user_id FK
    }
```
