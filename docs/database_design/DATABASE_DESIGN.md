# Database Design - CITY PROBLEM RADAR

## 1. City Entity

Purpose:
Store information about cities covered by the platform.

### Table: cities

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| city_id | INT | PRIMARY KEY | Unique city identifier |
| city_name | VARCHAR(100) | NOT NULL | Name of the city |
| state | VARCHAR(100) | NOT NULL | State in which the city is located |
| is_active | BOOLEAN | NOT NULL | Indicates whether the city is active |
| created_at | DATETIME | NOT NULL | Date and time when the record was created |

### Example Records

| city_id | city_name | state | is_active |
|---|---|---|---|
| 1 | Pune | Maharashtra | TRUE |
| 2 | Mumbai | Maharashtra | TRUE |
| 3 | Nagpur | Maharashtra | TRUE |
| 4 | Amravati | Maharashtra | TRUE |

## 2. User Entity

Purpose:
Store information about all registered users of the CITY PROBLEM RADAR platform, including Citizens, City Administrators and Data Analysts.

### Table: users

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| user_id | INT | PRIMARY KEY | Unique identifier for each user |
| full_name | VARCHAR(100) | NOT NULL | Full name of the user |
| email_address | VARCHAR(255) | NOT NULL, UNIQUE | User's email address |
| phone_number | VARCHAR(20) | NOT NULL, UNIQUE | User's mobile number |
| password_hash | VARCHAR(255) | NOT NULL | Securely hashed password |
| role_id | INT | NOT NULL, FOREIGN KEY | References roles.role_id |
| email_verified | BOOLEAN | NOT NULL | Indicates whether email is verified |
| is_active | BOOLEAN | NOT NULL | Indicates whether the account is active |
| created_at | DATETIME | NOT NULL | Date and time when the account was created |
| updated_at | DATETIME | NOT NULL | Date and time when the account was last updated |

### User Roles

| role_id | role_name |
|---|---|
| 1 | Citizen |
| 2 | City Administrator |
| 3 | Data Analyst |

### Business Rules

1. Every user must have a unique email address.
2. Every user must have a unique phone number.
3. Email verification is compulsory before account activation.
4. Each user can have only one role.
5. User passwords must be stored as secure password hashes.
6. Users can reset their passwords securely.
7. Deactivated user records must be preserved.
8. An administrator can be associated with multiple cities.
9. User account creation and update timestamps must be maintained.

## Permission Categories Entity

Purpose:
Organize permissions into logical categories for easier management.

### Table: permission_categories

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| category_id | INT | PRIMARY KEY | Unique identifier for each permission category |
| category_name | VARCHAR(100) | NOT NULL, UNIQUE | Name of the permission category |
| description | VARCHAR(255) | NOT NULL | Description of the category |
| is_active | BOOLEAN | NOT NULL | Indicates whether the category is active |
| created_at | DATETIME | NOT NULL | Date and time when the category was created |
| updated_at | DATETIME | NOT NULL | Date and time when the category was last updated |

### Example Categories

| category_id | category_name |
|---|---|
| 1 | Complaint Management |
| 2 | User Management |
| 3 | Analytics |
| 4 | Administration |

### Business Rules

1. Every category must have a unique name.
2. Every category must have a description.
3. Inactive categories must be preserved and not permanently deleted.
4. Deactivating a category must also deactivate its associated permissions through backend logic.
5. Category creation and update timestamps must be maintained.

## Permissions Entity

Purpose:
Store all actions that users can perform on the platform.

### Table: permissions

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| permission_id | INT | PRIMARY KEY | Unique identifier for each permission |
| category_id | INT | NOT NULL, FOREIGN KEY | References permission_categories.category_id |
| permission_code | VARCHAR(100) | NOT NULL, UNIQUE | Unique code identifying the permission |
| permission_name | VARCHAR(100) | NOT NULL | Human-readable name of the permission |
| description | VARCHAR(255) | NOT NULL | Explains what the permission allows |
| is_active | BOOLEAN | NOT NULL | Indicates whether the permission is active |
| created_at | DATETIME | NOT NULL | Date and time when the permission was created |
| updated_at | DATETIME | NOT NULL | Date and time when the permission was last updated |

### Example Permissions

| permission_id | category_id | permission_code | permission_name |
|---|---|---|---|
| 1 | 1 | COMPLAINT_CREATE | Create Complaint |
| 2 | 1 | COMPLAINT_UPDATE | Update Complaint |
| 3 | 1 | COMPLAINT_VIEW | View Complaint |
| 4 | 2 | USER_MANAGE | Manage Users |
| 5 | 3 | ANALYTICS_VIEW | View Analytics |

### Business Rules

1. Every permission must belong to exactly one category.
2. Every permission must have a unique permission code.
3. Permission names and descriptions are mandatory.
4. A permission can be assigned to multiple roles.
5. A permission can be deactivated but must not be permanently deleted.
6. Historical role-permission assignments must be preserved.
7. Inactive permissions cannot be newly assigned to roles.
8. A permission cannot be permanently deleted while historical assignments reference it.
9. Permission creation and update timestamps must be maintained.

## Role Permissions Entity

Purpose:
Create a relationship between roles and permissions to implement Role-Based Access Control (RBAC).

### Table: role_permissions

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| role_id | INT | PRIMARY KEY, FOREIGN KEY | References roles.role_id |
| permission_id | INT | PRIMARY KEY, FOREIGN KEY | References permissions.permission_id |
| assigned_at | DATETIME | NOT NULL | Date and time when the permission was assigned to the role |

### Example Records

| role_id | permission_id |
|---|---|
| 1 | 1 |
| 1 | 3 |
| 2 | 2 |
| 3 | 5 |

### Business Rules

1. Each role can have multiple permissions.
2. Each permission can be assigned to multiple roles.
3. The combination of role_id and permission_id must be unique.
4. Both columns must reference valid records in their respective tables.
5. Inactive permissions cannot be newly assigned to roles.
6. Existing role-permission assignments must be preserved for historical records.
7. Permission assignments must have a recorded timestamp.

## Roles Entity

Purpose:
Store and manage different roles available on the platform.

### Table: roles

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| role_id | INT | PRIMARY KEY | Unique identifier for each role |
| role_name | VARCHAR(50) | NOT NULL, UNIQUE | Unique name of the role |
| description | VARCHAR(255) | NOT NULL | Description of the role and its responsibilities |
| is_active | BOOLEAN | NOT NULL | Indicates whether the role is active |
| created_at | DATETIME | NOT NULL | Date and time when the role was created |
| updated_at | DATETIME | NOT NULL | Date and time when the role was last updated |

### Example Roles

| role_id | role_name | description |
|---|---|---|
| 1 | Citizen | Reports civic problems and tracks complaints |
| 2 | City Administrator | Manages civic complaints and city operations |
| 3 | Data Analyst | Analyzes civic data and generates reports |

### Business Rules

1. Every role must have a unique name.
2. Every role must have a description.
3. New roles can be added as platform requirements grow.
4. Inactive roles must be preserved and not permanently deleted.
5. Each user can have only one role.
6. Role permissions must be managed through the role_permissions table.
7. Role creation and update timestamps must be maintained.

## User Cities Entity

Purpose:
Maintain the association between users and the cities they are authorized to access or manage.

### Table: user_cities

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| user_id | INT | PRIMARY KEY, FOREIGN KEY | References users.user_id |
| city_id | INT | PRIMARY KEY, FOREIGN KEY | References cities.city_id |
| assigned_at | DATETIME | NOT NULL | Date and time when the user was associated with the city |

### Example Records

| user_id | city_id |
|---|---|
| 1 | 1 |
| 2 | 1 |
| 2 | 2 |
| 3 | 3 |

### Business Rules

1. A user can be associated with one or multiple cities.
2. A city can have multiple associated users.
3. The combination of user_id and city_id must be unique.
4. Both columns must reference valid records in their respective tables.
5. City access must follow the user's assigned role and permissions.
6. User-city associations must be recorded with a timestamp.
7. Removing a user's city access must not permanently delete the user or city records.

## Complaint Categories Entity

Purpose:
Store and manage categories used to classify civic complaints.

### Table: complaint_categories

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| complaint_category_id | INT | PRIMARY KEY | Unique identifier for each complaint category |
| category_name | VARCHAR(100) | NOT NULL, UNIQUE | Unique name of the complaint category |
| description | VARCHAR(255) | NOT NULL | Description of the complaint category |
| is_active | BOOLEAN | NOT NULL | Indicates whether the category is active |
| created_at | DATETIME | NOT NULL | Date and time when the category was created |
| updated_at | DATETIME | NOT NULL | Date and time when the category was last updated |

### Example Categories

| complaint_category_id | category_name |
|---|---|
| 1 | Roads and Potholes |
| 2 | Water Supply |
| 3 | Garbage and Sanitation |
| 4 | Street Lights |
| 5 | Drainage |
| 6 | Electricity |

### Business Rules

1. Every complaint category must have a unique name.
2. Every complaint category must have a description.
3. New complaint categories can be added as required.
4. Inactive categories must be preserved and not permanently deleted.
5. Only active categories can be selected for new complaints.
6. Category creation and update timestamps must be maintained.

## Departments Entity

Purpose:
Store and manage city-level departments responsible for handling civic complaints.

### Table: departments

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| department_id | INT | PRIMARY KEY | Unique identifier for each department |
| city_id | INT | NOT NULL, FOREIGN KEY | References cities.city_id |
| department_name | VARCHAR(100) | NOT NULL | Name of the department |
| description | VARCHAR(255) | NOT NULL | Description of the department and its responsibilities |
| is_active | BOOLEAN | NOT NULL | Indicates whether the department is active |
| created_at | DATETIME | NOT NULL | Date and time when the department was created |
| updated_at | DATETIME | NOT NULL | Date and time when the department was last updated |

### Unique Constraint

The combination of city_id and department_name must be unique.

### Example Departments

| department_id | city_id | department_name |
|---|---|---|
| 1 | 1 | Road Maintenance |
| 2 | 1 | Water Supply |
| 3 | 2 | Road Maintenance |
| 4 | 2 | Sanitation |
| 5 | 3 | Electrical Maintenance |

### Business Rules

1. Every department must belong to a valid city.
2. A city can have multiple departments.
3. The same department name can exist in different cities.
4. A department name must be unique within its city.
5. Every department must have a description.
6. Inactive departments must be preserved and not permanently deleted.
7. Only active departments can receive new complaint assignments.
8. Department creation and update timestamps must be maintained.

## Complaints Entity

Purpose:
Store civic complaints submitted by citizens across multiple cities.

### Table: complaints

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| complaint_id | BIGINT | PRIMARY KEY | Unique identifier for each complaint |
| user_id | INT | NOT NULL, FOREIGN KEY | References users.user_id |
| city_id | INT | NOT NULL, FOREIGN KEY | References cities.city_id |
| complaint_category_id | INT | NOT NULL, FOREIGN KEY | References complaint_categories.complaint_category_id |
| status_id | INT | NOT NULL, FOREIGN KEY | References complaint_statuses.status_id |
| title | VARCHAR(150) | NOT NULL | Short title describing the complaint |
| description | TEXT | NOT NULL | Detailed description of the civic problem |
| location_description | VARCHAR(255) | NOT NULL | Physical location of the problem |
| latitude | DECIMAL(10,7) | NULL | Geographic latitude of the problem location |
| longitude | DECIMAL(10,7) | NULL | Geographic longitude of the problem location |
| duplicate_of_complaint_id | BIGINT | NULL, FOREIGN KEY | References complaints.complaint_id for duplicate tracking |
| submitted_at | DATETIME | NOT NULL | Date and time when the complaint was submitted |
| updated_at | DATETIME | NOT NULL | Date and time when the complaint was last updated |
| resolved_at | DATETIME | NULL | Date and time when the complaint was resolved |

### Business Rules

1. Every complaint must be submitted by a valid registered user.
2. Every complaint must belong to a valid city.
3. Every complaint must have an active complaint category at submission time.
4. Department assignments must be recorded in the complaint_assignments table, and the assigned department must belong to the same city as the complaint.
5. A complaint must have a valid current status.
6. Department assignment may remain pending when a complaint is first submitted. The current department, when assigned, must be identified through the complaint's single current assignment record (is_current = TRUE).
7. Duplicate complaints must reference an existing original complaint.
8. A complaint cannot reference itself as a duplicate.
9. Complaint submission and update timestamps must be maintained.
10. The resolved_at field must be populated when a complaint is resolved.
11. Complaint records must be preserved for historical analysis.
12. Every complaint status change must be recorded in a separate status history table.
13. Latitude and longitude are optional, but when provided they must contain valid geographic coordinates.

## Complaint Statuses Entity

Purpose:
Store and manage the lifecycle statuses of civic complaints.

### Table: complaint_statuses

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| status_id | INT | PRIMARY KEY | Unique identifier for each complaint status |
| status_name | VARCHAR(50) | NOT NULL, UNIQUE | Unique name of the complaint status |
| description | VARCHAR(255) | NOT NULL | Explanation of the complaint status |
| is_active | BOOLEAN | NOT NULL | Indicates whether the status is active |
| created_at | DATETIME | NOT NULL | Date and time when the status was created |
| updated_at | DATETIME | NOT NULL | Date and time when the status was last updated |

### Example Statuses

| status_id | status_name |
|---|---|
| 1 | Verified |
| 2 | Assigned |
| 3 | In Progress |
| 4 | Resolved |
| 5 | Rejected |
| 6 | Reopen |

### Business Rules

1. Every complaint must have a valid status.
2. Each status name must be unique.
3. Every status must have a description.
4. New statuses can be added as the platform evolves.
5. Inactive statuses must be preserved and not permanently deleted.
6. Only active statuses can be assigned to new status updates.
7. Complaint status creation and update timestamps must be maintained.

## Complaint Status History Entity

Purpose:
Maintain a complete history of status changes for every civic complaint.

### Table: complaint_status_history

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| history_id | BIGINT | PRIMARY KEY | Unique identifier for each status history record |
| complaint_id | BIGINT | NOT NULL, FOREIGN KEY | References complaints.complaint_id |
| status_id | INT | NOT NULL, FOREIGN KEY | References complaint_statuses.status_id |
| changed_by_user_id | INT | NULL, FOREIGN KEY | References users.user_id; NULL for system-generated changes |
| remarks | TEXT | NULL | Explanation or update about the status change |
| changed_at | DATETIME | NOT NULL | Date and time when the status change occurred |

### Business Rules

1. Every status history record must belong to a valid complaint.
2. Every status history record must reference a valid complaint status.
3. Status changes made by users must record the responsible user.
4. System-generated status changes may have a NULL changed_by_user_id.
5. Every status change must have a recorded timestamp.
6. Historical status records must never be overwritten or permanently deleted.
7. Status history records must be stored in chronological order.
8. The latest status history record must match the current status in the complaints table.
9. Remarks may be provided to explain a status change.

## Complaint Attachments Entity

Purpose:
Store metadata and storage references for photos and supporting documents uploaded with civic complaints.

### Table: complaint_attachments

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| attachment_id | BIGINT | PRIMARY KEY | Unique identifier for each attachment |
| complaint_id | BIGINT | NOT NULL, FOREIGN KEY | References complaints.complaint_id |
| uploaded_by_user_id | INT | NOT NULL, FOREIGN KEY | References users.user_id |
| file_name | VARCHAR(255) | NOT NULL | Original name of the uploaded file |
| file_path | VARCHAR(500) | NOT NULL | Storage location or object key of the file |
| file_type | VARCHAR(100) | NOT NULL | MIME type of the uploaded file |
| file_size_bytes | BIGINT | NOT NULL | Size of the uploaded file in bytes |
| uploaded_at | DATETIME | NOT NULL | Date and time when the attachment was uploaded |

### Example Records

| attachment_id | complaint_id | uploaded_by_user_id | file_name |
|---|---|---|---|
| 1 | 101 | 1 | pothole.jpg |
| 2 | 101 | 1 | road_damage.jpg |
| 3 | 102 | 2 | garbage.jpg |

### Business Rules

1. Every attachment must belong to a valid complaint.
2. Every attachment must be uploaded by a valid user.
3. A complaint can have multiple attachments.
4. File names, storage paths, file types and file sizes must be recorded.
5. Only approved file types and file sizes can be uploaded.
6. Actual file contents must be stored in file or object storage, not directly in the database.
7. Access to attachments must follow complaint access permissions.
8. Attachment upload timestamps must be maintained.
9. Removing an attachment must follow the platform's retention and audit policies.

## Maintenance Schedules Entity

Purpose:
Store planned civic maintenance and repair activities so citizens can view upcoming work, scheduled dates and progress updates.

### Table: maintenance_schedules

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| schedule_id | BIGINT | PRIMARY KEY | Unique identifier for each maintenance schedule |
| city_id | INT | NOT NULL, FOREIGN KEY | References cities.city_id |
| department_id | INT | NOT NULL, FOREIGN KEY | References departments.department_id |
| complaint_id | BIGINT | NULL, FOREIGN KEY | References complaints.complaint_id when the work is related to a complaint |
| title | VARCHAR(150) | NOT NULL | Title of the planned maintenance work |
| description | TEXT | NOT NULL | Details of the maintenance or repair work |
| location_description | VARCHAR(255) | NOT NULL | Location where the work will take place |
| scheduled_start_at | DATETIME | NOT NULL | Planned start date and time |
| scheduled_end_at | DATETIME | NULL | Planned completion date and time |
| schedule_status | VARCHAR(50) | NOT NULL | Current status of the maintenance schedule |
| created_at | DATETIME | NOT NULL | Date and time when the schedule was created |
| updated_at | DATETIME | NOT NULL | Date and time when the schedule was last updated |

### Example Records

| schedule_id | city_id | department_id | complaint_id | title | schedule_status |
|---|---|---|---|---|---|
| 1 | 1 | 1 | 101 | Road Repair | Scheduled |
| 2 | 1 | 2 | NULL | Pipeline Maintenance | Scheduled |
| 3 | 2 | 3 | 102 | Drain Cleaning | In Progress |

### Schedule Status Values

1. Scheduled
2. In Progress
3. Completed
4. Delayed
5. Cancelled

### Business Rules

1. Every maintenance schedule must belong to a valid city.
2. Every maintenance schedule must be assigned to a valid department.
3. The department must belong to the same city as the maintenance schedule.
4. A maintenance schedule may optionally be linked to a complaint.
5. The scheduled start date and time must be recorded.
6. The scheduled end date and time may be NULL if not yet decided.
7. The scheduled end time must be later than the scheduled start time when provided.
8. Only valid schedule status values can be assigned.
9. Citizens must be able to view relevant maintenance schedules for their areas.
10. Changes to maintenance schedules must update the updated_at timestamp.
11. Completed or cancelled maintenance schedules must be preserved for historical reporting.
12. Only authorized users can create or update maintenance schedules.

## Complaint Assignments Entity

Purpose:
Maintain the assignment history of complaints to city departments and record which authorized administrator made each assignment.

### Table: complaint_assignments

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| assignment_id | BIGINT | PRIMARY KEY | Unique identifier for each assignment |
| complaint_id | BIGINT | NOT NULL, FOREIGN KEY | References complaints.complaint_id |
| department_id | INT | NOT NULL, FOREIGN KEY | References departments.department_id |
| assigned_by_user_id | INT | NOT NULL, FOREIGN KEY | References users.user_id |
| assigned_at | DATETIME | NOT NULL | Date and time when the complaint was assigned |
| remarks | TEXT | NULL | Additional assignment details or reason |
| is_current | BOOLEAN | NOT NULL | Indicates whether this is the current assignment |
| created_at | DATETIME | NOT NULL | Date and time when the assignment record was created |

### Example Records

| assignment_id | complaint_id | department_id | assigned_by_user_id | is_current |
|---|---|---|---|---|
| 1 | 101 | 1 | 2 | FALSE |
| 2 | 101 | 2 | 2 | TRUE |
| 3 | 102 | 3 | 2 | TRUE |

### Business Rules

1. Every assignment must belong to a valid complaint.
2. Every assignment must reference a valid department.
3. Every assignment must record the administrator who made the assignment.
4. The assigned department must belong to the same city as the complaint.
5. A complaint can have multiple assignment records over time.
6. Only one assignment per complaint can be marked as current.
7. When a complaint is reassigned, the previous current assignment must be marked as inactive before creating the new assignment.
8. Previous assignment records must never be permanently deleted.
9. Assignment timestamps must be maintained.
10. Only authorized administrators can assign or reassign complaints.
11. Assignment changes must be preserved for historical reporting and auditing.

## Notifications Entity

Purpose:
Store notifications sent to citizens and authorized users about complaint updates, maintenance schedules and important platform announcements.

### Table: notifications

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| notification_id | BIGINT | PRIMARY KEY | Unique identifier for each notification |
| user_id | INT | NOT NULL, FOREIGN KEY | References users.user_id and identifies the notification recipient |
| complaint_id | BIGINT | NULL, FOREIGN KEY | References complaints.complaint_id when the notification is related to a complaint |
| title | VARCHAR(150) | NOT NULL | Notification heading |
| message | TEXT | NOT NULL | Detailed notification message |
| notification_type | VARCHAR(50) | NOT NULL | Category of notification |
| is_read | BOOLEAN | NOT NULL | Indicates whether the notification has been read |
| created_at | DATETIME | NOT NULL | Date and time when the notification was created |
| read_at | DATETIME | NULL | Date and time when the notification was read |

### Example Records

| notification_id | user_id | complaint_id | title | notification_type | is_read |
|---|---|---|---|---|---|
| 1 | 1 | 101 | Complaint Verified | Complaint Update | FALSE |
| 2 | 1 | 101 | Complaint Assigned | Assignment Update | FALSE |
| 3 | 2 | NULL | Platform Announcement | General Announcement | TRUE |

### Business Rules

1. Every notification must belong to a valid user.
2. A notification may optionally be associated with a valid complaint.
3. Every notification must have a title and message.
4. Notification types must follow approved platform categories.
5. New notifications must initially have is_read set to FALSE.
6. When a user reads a notification, is_read must be updated to TRUE.
7. The read_at timestamp must be recorded when a notification is read.
8. The read_at field must remain NULL for unread notifications.
9. Notifications must be accessible only to their intended recipients and authorized administrators.
10. Notification creation timestamps must be maintained.
11. Historical notifications must be preserved according to the platform's retention policy.
12. Users must not be allowed to modify notifications belonging to other users.

## Maintenance Schedule History Entity

Purpose:
Maintain a historical record of changes made to maintenance schedules, including status changes and scheduled date updates.

### Table: maintenance_schedule_history

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| history_id | BIGINT | PRIMARY KEY | Unique identifier for each history record |
| schedule_id | BIGINT | NOT NULL, FOREIGN KEY | References maintenance_schedules.schedule_id |
| changed_by_user_id | INT | NULL, FOREIGN KEY | References users.user_id; NULL for system-generated changes |
| old_status | VARCHAR(50) | NULL | Previous maintenance schedule status |
| new_status | VARCHAR(50) | NOT NULL | New maintenance schedule status |
| old_start_at | DATETIME | NULL | Previous scheduled start date and time |
| new_start_at | DATETIME | NULL | Updated scheduled start date and time |
| old_end_at | DATETIME | NULL | Previous scheduled end date and time |
| new_end_at | DATETIME | NULL | Updated scheduled end date and time |
| change_reason | TEXT | NULL | Reason for the schedule change |
| changed_at | DATETIME | NOT NULL | Date and time when the change occurred |

### Example Records

| history_id | schedule_id | old_status | new_status | change_reason |
|---|---|---|---|---|
| 1 | 1 | NULL | Scheduled | Initial schedule created |
| 2 | 1 | Scheduled | Delayed | Heavy rainfall |
| 3 | 1 | Delayed | In Progress | Repair work started |

### Business Rules

1. Every history record must belong to a valid maintenance schedule.
2. User-generated changes must record the responsible user.
3. System-generated changes may have a NULL changed_by_user_id.
4. Every history record must contain a new status.
5. Previous and updated schedule dates must be recorded when dates change.
6. A reason may be recorded for schedule changes.
7. Every change must have a recorded timestamp.
8. Historical records must never be overwritten or permanently deleted.
9. History records must be maintained in chronological order.
10. The latest history record must remain consistent with the current maintenance schedule.
11. Only authorized users or approved system processes can update maintenance schedules.
12. Historical schedule changes must be available for reporting and audit purposes.

## Audit Logs Entity

Purpose:
Maintain an audit trail of important actions performed by users and automated system processes across the platform.

### Table: audit_logs

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| audit_log_id | BIGINT | PRIMARY KEY | Unique identifier for each audit log record |
| user_id | INT | NULL, FOREIGN KEY | References users.user_id; NULL for system-generated actions |
| action_type | VARCHAR(50) | NOT NULL | Type of action performed, such as INSERT, UPDATE, DELETE or LOGIN |
| entity_name | VARCHAR(100) | NOT NULL | Name of the affected database entity or table |
| entity_record_id | VARCHAR(100) | NOT NULL | Identifier of the affected record |
| old_values | JSON | NULL | Previous values of the affected record |
| new_values | JSON | NULL | New values of the affected record |
| ip_address | VARCHAR(45) | NULL | IP address associated with the action |
| created_at | DATETIME | NOT NULL | Date and time when the action occurred |

### Example Records

| audit_log_id | user_id | action_type | entity_name | entity_record_id |
|---|---|---|---|---|
| 1 | 2 | UPDATE | complaints | 101 |
| 2 | 2 | UPDATE | maintenance_schedules | 1 |
| 3 | NULL | UPDATE | users | 5 |

### Business Rules

1. Every audit log must have a unique identifier.
2. User-generated actions must record the responsible user.
3. System-generated actions may have a NULL user_id.
4. Every audit log must record the action type and affected entity.
5. The affected record identifier must be recorded.
6. Previous and updated values should be recorded when applicable.
7. The IP address may be recorded when available.
8. Every audit log must have a recorded timestamp.
9. Audit log records must never be modified or permanently deleted through normal application operations.
10. Sensitive information such as passwords, password hashes, authentication tokens and secrets must never be stored in audit log values.
11. Access to audit logs must be restricted to authorized users.
12. Audit logs must be available for security monitoring, troubleshooting and historical auditing.

# Database Relationship Mapping

## 1. City Relationships

The cities table acts as a parent entity for several platform entities.

| Parent Table | Parent Column | Child Table | Child Column | Relationship |
|---|---|---|---|---|
| cities | city_id | departments | city_id | One-to-Many |
| cities | city_id | complaints | city_id | One-to-Many |
| cities | city_id | user_cities | city_id | One-to-Many |
| cities | city_id | maintenance_schedules | city_id | One-to-Many |

### Business Rules

1. A city can have multiple departments.
2. A city can receive multiple complaints.
3. A city can be associated with multiple users through the user_cities table.
4. A city can have multiple maintenance schedules.
5. Every child record must reference a valid city wherever a city foreign key is defined.
6. The user_cities table establishes a many-to-many relationship between users and cities.

## 2. User and Role Relationships

The roles table defines the roles available on the platform, while the users table stores the role assigned to each user.

| Parent Table | Parent Column | Child Table | Child Column | Relationship |
|---|---|---|---|---|
| roles | role_id | users | role_id | One-to-Many |
| users | user_id | user_cities | user_id | One-to-Many |
| users | user_id | complaints | user_id | One-to-Many |
| users | user_id | complaint_attachments | uploaded_by_user_id | One-to-Many |
| users | user_id | complaint_status_history | changed_by_user_id | One-to-Many |
| users | user_id | complaint_assignments | assigned_by_user_id | One-to-Many |
| users | user_id | notifications | user_id | One-to-Many |
| users | user_id | maintenance_schedule_history | changed_by_user_id | One-to-Many |
| users | user_id | audit_logs | user_id | One-to-Many |

### Business Rules

1. Every user must have one valid role.
2. A role can be assigned to multiple users.
3. Each user can be associated with multiple cities through user_cities.
4. A user can submit multiple complaints.
5. A user can upload multiple complaint attachments.
6. A user can perform multiple status changes and complaint assignments.
7. A user can receive multiple notifications.
8. User actions must follow their assigned roles and permissions.

## 3. Complaint Relationships



The complaints table is the central entity of the platform. It connects citizens' reports with categories, statuses, attachments, notifications and historical records. Department assignments and their history are managed through the complaint_assignments table.

| Parent Table | Parent Column | Child Table | Child Column | Relationship |
|---|---|---|---|---|
| complaint_categories | complaint_category_id | complaints | complaint_category_id | One-to-Many |
| complaint_statuses | status_id | complaints | status_id | One-to-Many |
| complaint_statuses | status_id | complaint_status_history | status_id | One-to-Many |
| complaints | complaint_id | complaint_status_history | complaint_id | One-to-Many |
| complaints | complaint_id | complaint_attachments | complaint_id | One-to-Many |
| complaints | complaint_id | complaint_assignments | complaint_id | One-to-Many |
| complaints | complaint_id | maintenance_schedules | complaint_id | One-to-Many |
| complaints | complaint_id | notifications | complaint_id | One-to-Many |
| complaints | complaint_id | complaints | duplicate_of_complaint_id | Self-Referencing |

### Business Rules

1. Every complaint must belong to one valid complaint category.
2. Every complaint must have one valid current status.
3. A complaint can have multiple status history records.
4. A complaint can have multiple attachments.
5. A complaint can have multiple assignment history records.
6. A complaint can be associated with multiple notifications.
7. A complaint may reference another complaint as its original complaint when it is identified as a duplicate.
8. One original complaint can be referenced by multiple duplicate complaints.
9. A complaint may have no department assigned initially.
10. Any department assigned to a complaint through the complaint_assignments table must belong to the same city as the complaint.
11. Complaint and status history records must be preserved for auditing and tracking.

## 4. Department Relationships

The departments table stores city-specific departments responsible for handling civic complaints and maintenance activities.

| Parent Table | Parent Column | Child Table | Child Column | Relationship |
|---|---|---|---|---|
| cities | city_id | departments | city_id | One-to-Many |
| departments | department_id | complaint_assignments | department_id | One-to-Many |
| departments | department_id | maintenance_schedules | department_id | One-to-Many |

### Business Rules

1. Every department must belong to one valid city.
2. A city can have multiple departments.
3. A department can be associated with multiple complaint assignment records over time.
4. A department can manage multiple maintenance schedules.
5. Department names must be unique within the same city.
6. Inactive departments must be preserved for historical records.
7. Complaint assignments and maintenance schedules associated with a department must belong to the same city as that department.

## 5. Roles and Permissions Relationships

The platform uses Role-Based Access Control (RBAC) to manage user access. Roles are connected to permissions through the role_permissions junction table, while permission categories organize related permissions.

| Parent Table | Parent Column | Child Table | Child Column | Relationship |
|---|---|---|---|---|
| permission_categories | category_id | permissions | category_id | One-to-Many |
| roles | role_id | role_permissions | role_id | One-to-Many |
| permissions | permission_id | role_permissions | permission_id | One-to-Many |

### Business Rules

1. A permission must belong to one valid permission category.
2. A permission category can contain multiple permissions.
3. A role can have multiple permissions.
4. A permission can be assigned to multiple roles.
5. The role_permissions table manages the many-to-many relationship between roles and permissions.
6. The same permission cannot be assigned more than once to the same role.
7. Inactive permissions cannot be newly assigned to roles.
8. User access must be determined by the permissions assigned to their role.
9. Historical role-permission associations must be managed through authorized access-management operations, without deleting referenced role or permission records.

## 6. Maintenance Schedule Relationships

The maintenance_schedules table stores planned and ongoing civic maintenance activities. The maintenance_schedule_history table preserves changes made to each schedule over time.

| Parent Table | Parent Column | Child Table | Child Column | Relationship |
|---|---|---|---|---|
| maintenance_schedules | schedule_id | maintenance_schedule_history | schedule_id | One-to-Many |

### Business Rules

1. Every maintenance schedule history record must reference one valid maintenance schedule.
2. A maintenance schedule can have multiple history records.
3. Every schedule status or date change must be recorded in the history table.
4. User-generated changes must record the responsible user.
5. System-generated changes may have a NULL changed_by_user_id.
6. Previous history records must never be overwritten or permanently deleted.
7. Schedule history must preserve the chronological sequence of changes.
8. The current maintenance schedule details must remain consistent with the latest applicable history record.

## 7. Audit Log Relationships

The audit_logs table maintains a record of important user and system activities performed on the platform. It supports security monitoring, troubleshooting and accountability.

| Parent Table | Parent Column | Child Table | Child Column | Relationship |
|---|---|---|---|---|
| users | user_id | audit_logs | user_id | One-to-Many |

### Business Rules

1. An audit log may be associated with one valid user.
2. A user can generate multiple audit log records.
3. System-generated audit records may have a NULL user_id.
4. Every audit log must identify the action type and affected entity.
5. Old and new values may be stored to track changes.
6. Audit records must not expose passwords, password hashes, authentication tokens or other secrets.
7. Audit records must be protected from unauthorized modification or deletion.
8. Audit logs must be accessible only to authorized users.
