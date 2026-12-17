# Suspicious Login Detection Lab

A personal cybersecurity project using MySQL to analyze simulated authentication logs, identify suspicious login patterns, and practice basic Tier 1 security triage.

## Project Overview

This lab simulates an authentication log investigation. Using SQL queries, I analyzed login events to identify unusual activity, examine supporting evidence, assign proposed alert priorities, and document recommended analyst actions.

The project focuses on developing foundational skills relevant to cybersecurity operations, particularly authentication log analysis, suspicious activity detection, documentation, and escalation.

## Tools and Technologies

- **MySQL** – Database querying and log analysis
- **XAMPP / phpMyAdmin** – Local database environment
- **SQL** – Filtering, grouping, aggregation, and investigation queries
- **GitHub** – Project documentation and version control

## Dataset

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

## Investigation Areas

The investigation focused on four authentication patterns:

1. **Repeated Failed Logins Followed by Success** – Examined an account with nine consecutive failures followed by a successful login from the same foreign IP.
2. **Cross-Country Authentication** – Identified successful logins from the Philippines and United States within an 18-minute interval.
3. **Unusual Login Hours** – Reviewed repeated successful logins between midnight and 4:59 AM.
4. **Multiple-Account Login Attempts** – Identified eight failed login attempts against eight different accounts from one source IP.

## Key Findings

| Finding | Observation | Proposed Priority |
|---|---|---|
| Repeated failures followed by success | Nine failures followed by a successful login | High |
| Cross-country authentication | Two country locations within 18 minutes | High |
| Unusual login hours | Seven early-morning successful logins | Low |
| Multiple-account attempts | Eight accounts targeted from one IP | High |

These are suspicious indicators, not confirmed security incidents or account compromises.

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
