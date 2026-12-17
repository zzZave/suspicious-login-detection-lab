# Suspicious Login Detection Lab

A personal cybersecurity project using MySQL to analyze simulated authentication logs, identify suspicious login patterns, and practice basic Tier 1 security triage.

## Project Overview

This lab simulates an authentication log investigation. Using SQL queries, I analyzed login events to identify unusual activity, examine supporting evidence, assign proposed alert priorities, and document recommended analyst actions.

The project focuses on developing foundational skills relevant to cybersecurity operations, particularly authentication log analysis, suspicious activity detection, documentation, and escalation.

## Objectives

- Analyze authentication logs using SQL.
- Identify suspicious login patterns and unusual account activity.
- Examine timestamps, IP addresses, countries, and device information.
- Document investigation evidence and proposed alert priorities.
- Practice simulated Tier 1 security triage and analyst handoff reporting.

## Tools and Technologies

- **MySQL** – Database querying and log analysis
- **XAMPP / phpMyAdmin** – Local database environment
- **SQL** – Filtering, grouping, aggregation, and investigation queries
- **GitHub** – Project documentation and version control

## Dataset Overview

The project uses a simulated CSV dataset containing:

| Metric | Value |
|---|---:|
| Login events | 137 |
| Unique accounts | 20 |
| Successful logins | 117 |
| Failed logins | 20 |
| Review period | December 1–14, 2026 |

Each record contains a username, login timestamp, IP address, country, authentication status, and device information.

**Note:** All records are simulated and do not represent actual users or security incidents.

## Investigation Areas and Findings

### 1. Repeated Failed Logins Followed by Success

Identified nine consecutive failed login attempts against one account, followed by a successful login from the same foreign IP address and device signature.

**Proposed priority:** High

### 2. Cross-Country Authentication

Identified successful logins from the Philippines and United States for the same account within an 18-minute interval.

**Proposed priority:** High

### 3. Unusual Login Hours

Identified seven successful logins occurring between midnight and 4:59 AM from the same IP address and device signature.

**Proposed priority:** Low

### 4. Multiple-Account Login Attempts

Identified eight failed login attempts targeting eight different accounts from a single Netherlands-based IP address. No successful login was recorded from that IP.

**Proposed priority:** High

These are suspicious indicators, not confirmed security incidents or account compromises.

## Investigation Evidence

Screenshots below show selected MySQL query results from the investigation.

### Dataset Validation

![Dataset Validation](screenshots/01-dataset-validation.png)

### Repeated Failed Logins Followed by Success

![MCRUZ Login Investigation](screenshots/02-mcruz-login-investigation.png)

### Cross-Country Authentication

![LREYES Login Investigation](screenshots/03-lreyes-impossible-travel.png)

### Multiple-Account Login Attempts

![Multiple Account Login Attempts](screenshots/04-multi-account-login-attempts.png)

## Repository Structure

```text
suspicious-login-detection-lab/
│
├── README.md
├── findings.md
├── schema.sql
├── queries.sql
├── login_events.csv
│
└── screenshots/
    ├── 01-dataset-validation.png
    ├── 02-mcruz-login-investigation.png
    ├── 03-lreyes-impossible-travel.png
    └── 04-multi-account-login-attempts.png
```

## Setup and Usage

### Prerequisites

- XAMPP
- MySQL
- phpMyAdmin
- GitHub repository files

### 1. Create the Database

Start Apache and MySQL through XAMPP.

Open phpMyAdmin and execute the SQL statements in `schema.sql` to create the database and `login_events` table.

### 2. Import the Dataset

1. Select the `login_detection` database in phpMyAdmin.
2. Open the **Import** tab.
3. Select `login_events.csv`.
4. Choose CSV as the import format.
5. Use a comma as the field separator and double quotes as the field enclosure.
6. Specify the CSV column names:

   `event_id,username,login_time,ip_address,country,status,device`

7. Execute the import and verify the imported records.

### 3. Run the Investigation Queries

Open the SQL tab in phpMyAdmin and execute the queries in `queries.sql`.

The queries cover:
- Dataset validation
- Failed login analysis
- Cross-country authentication
- Unusual login-hour detection
- Multiple-account login attempts

## Skills Practiced

- SQL querying and data aggregation
- Authentication log analysis
- Identification of suspicious login patterns
- IP address and timestamp analysis
- Basic alert prioritization
- Simulated Tier 1 security triage
- Evidence documentation and analyst handoff reporting

## Limitations

- The dataset is simulated.
- IP geolocation may not accurately represent a user's physical location.
- MFA records, session information, endpoint telemetry, and user confirmation were unavailable.
- Findings require further validation before any real-world security action.
- Alert priorities are proposed for this learning exercise and are not universal severity classifications.

## Project Outcome

Completed a simulated authentication log investigation using MySQL, identifying four notable suspicious login patterns across 137 events and documenting evidence, proposed priorities, and recommended Tier 1 follow-up actions.

**Project Type:** Personal Cybersecurity Lab  
**Status:** Completed
