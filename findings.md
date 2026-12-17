# Suspicious Login Detection Lab – Findings Report

## 1. Project Overview

This project is a personal cybersecurity lab using simulated login records to practice identifying suspicious authentication patterns through MySQL.

The goal was to analyze login activity, identify unusual behavior, document supporting evidence, and recommend appropriate Tier 1 analyst actions.

**Tools Used:** MySQL, SQL, XAMPP, phpMyAdmin

**Dataset:** `login_events.csv` (simulated login data)

## 2. Dataset Summary

The imported dataset contained the following records after removing the incorrectly imported CSV header row:

| Metric | Result |
|---|---:|
| Total login events | 137 |
| Unique user accounts | 20 |
| Successful logins | 117 |
| Failed logins | 20 |
| First recorded date | December 1, 2026 |
| Last recorded date | December 14, 2026 |

The dataset includes usernames, timestamps, IP addresses, countries, login statuses, and device information.

## 3. Key Findings

### Finding 1: Repeated Failed Logins Followed by Success

**Account:** `mcruz`  
**Source IP:** `185.220.101.5`  
**Country:** Russia (RU)  
**Date:** December 9, 2026  
**Proposed Priority:** High

**Evidence:**
- Nine consecutive failed login attempts occurred between 14:02 and 14:05.
- Attempts originated from the same Russian IP address.
- All attempts used Linux Firefox.
- A successful login occurred 25 seconds after the final failed attempt.
- The successful login used the same IP address and device signature.

**Assessment:**

This pattern is consistent with password guessing followed by successful account access. However, the available records do not prove that the account was compromised or that the successful login was unauthorized.

**Recommended Tier 1 Actions:**
- Escalate for account activity review.
- Verify the login with the account owner.
- Review MFA activity and active sessions if available.
- If unauthorized access is confirmed, recommend a password reset and session revocation according to policy.

### Finding 2: Successful Logins from Different Countries Within a Short Time

**Account:** `lreyes`  
**Countries:** Philippines (PH) and United States (US)  
**Date:** December 11, 2026  
**Proposed Priority:** High

**Evidence:**
- A successful login from the Philippines occurred at 10:05.
- Another successful login from the United States occurred at 10:23.
- The two logins were only 18 minutes apart.
- The Philippine login used IP `112.200.164.8` and Android App.
- The US login used IP `45.33.32.156` and Windows Chrome.

**Assessment:**

The short interval between successful logins from two different countries is a possible impossible-travel indicator. Ordinary physical travel would not explain this pattern. However, VPN usage, remote access, proxy services, or inaccurate IP geolocation could explain it.

**Recommended Tier 1 Actions:**
- Verify whether the user was traveling or using a VPN.
- Confirm whether the US login and device are recognized.
- Review authentication and MFA records if available.
- Escalate if the activity cannot be verified.

### Finding 3: Repeated Successful Logins During Unusual Hours

**Account:** `jtan`  
**Source IP:** `112.200.33.57`  
**Country:** Philippines (PH)  
**Proposed Priority:** Low

**Evidence:**
- Seven successful logins occurred between midnight and 4:59 AM.
- The events were recorded on December 3, 4, 6, 7, 10, 11, and 13.
- All seven logins originated from the same Philippine IP address.
- All used Windows Chrome.

**Assessment:**

The repeated early-morning activity is an unusual login pattern worth reviewing. However, the consistency of the IP address and device may indicate legitimate night-shift work or scheduled activity. There is not enough evidence to classify it as malicious.

**Recommended Tier 1 Actions:**
- Check the user's normal working schedule.
- Confirm whether the login times are expected.
- Monitor for changes in IP address, device, or login behavior.
- Keep the finding at low priority unless additional suspicious evidence appears.

### Finding 4: One IP Address Attempting to Access Multiple Accounts

**Source IP:** `91.240.118.172`  
**Country:** Netherlands (NL)  
**Targeted Accounts:** 8  
**Proposed Priority:** High

**Evidence:**
- Eight different accounts received failed login attempts.
- Each account had one recorded failed attempt.
- Attempts occurred approximately 40 seconds apart.
- All attempts originated from the same IP address.
- All used the Linux curl device signature.
- All eight attempts failed.
- No successful login was recorded from this IP.

**Assessment:**

The repeated attempts against multiple accounts from one source, using a consistent device signature and timing pattern, are consistent with automated account probing or password-spraying behavior. The dataset does not establish the attacker's identity or intent.

**Recommended Tier 1 Actions:**
- Escalate the source IP and affected accounts for review.
- Check for additional authentication activity from the same IP.
- Recommend blocking or restricting the source IP subject to organizational approval and policy.
- Review rate limiting, account lockout, and MFA protections.
- Continue monitoring for related attempts.

## 4. Proposed Alert Priority Summary

The following priorities are proposed for this simulated lab. They are not universal severity classifications.

| Finding | Account / Source | Proposed Priority | Reason |
|---|---|---|---|
| Repeated failures followed by success | `mcruz` | High | Successful login immediately followed nine failures from the same foreign source |
| Cross-country logins | `lreyes` | High | Two successful logins from different countries 18 minutes apart |
| Multiple-account attempts | `91.240.118.172` | High | Failed attempts against eight accounts from one source |
| Early-morning logins | `jtan` | Low | Repeated unusual login hours without other confirmed suspicious indicators |

## 5. Simulated Tier 1 Analyst Disposition

| Alert | Initial Assessment | Tier 1 Disposition |
|---|---|---|
| `mcruz` login activity | Possible unauthorized account access | Escalate for account verification and session review |
| `lreyes` login activity | Possible impossible-travel event | Escalate for user, location, and VPN verification |
| Netherlands IP activity | Possible automated account probing | Escalate for source IP review and monitoring |
| `jtan` login activity | Unusual but potentially legitimate schedule | Request context and continue monitoring |

No account compromise or successful attack is confirmed by this dataset. Further investigation would require additional evidence and appropriate authorization.

## 6. Simulated Analyst Handoff Report

**Project:** Suspicious Login Detection Lab  
**Review Period:** December 1–14, 2026  
**Records Reviewed:** 137 login events

### Summary of Work
- Reviewed 137 simulated authentication events across 20 accounts.
- Identified 20 failed and 117 successful login events.
- Investigated repeated failed attempts, cross-country logins, unusual login hours, and multi-account login attempts.
- Documented four notable patterns and assigned proposed priorities.
- Prepared recommended follow-up actions for a simulated Tier 1 security analyst.

### Items Requiring Follow-up
1. **`mcruz`:** Verify the successful login following nine failed attempts from a Russian IP.
2. **`lreyes`:** Verify the US login recorded 18 minutes after a successful Philippine login.
3. **`91.240.118.172`:** Review the source associated with failed attempts against eight accounts.
4. **`jtan`:** Confirm whether repeated early-morning logins match the user's expected schedule.

### Pending Actions
- Obtain user confirmation where appropriate.
- Review MFA, session, and authentication details if available.
- Check source IP reputation using approved threat intelligence resources.
- Escalate high-priority findings according to organizational procedures.
- Continue monitoring for additional suspicious activity.

**Handoff Status:** Pending further investigation. No confirmed compromise.

## 7. Limitations

- The dataset contains simulated records and does not represent actual organizational activity.
- IP-based country information may be inaccurate.
- No MFA events, password details, session records, or endpoint telemetry were available.
- No external threat intelligence or user confirmation was performed.
- Findings are indicators requiring validation, not confirmed security incidents.
- Proposed priorities are for learning purposes and may differ from an organization's actual incident classification policy.

## 8. Skills Practiced

- SQL querying and filtering
- Grouping and aggregating authentication records
- Identifying unusual login patterns
- Reviewing IP addresses, timestamps, countries, and device signatures
- Evidence-based security analysis
- Basic alert prioritization
- Simulated Tier 1 triage and escalation
- Technical documentation and analyst handoff reporting

## 9. Conclusion

This lab provided practical experience analyzing authentication logs with MySQL and identifying patterns that may indicate suspicious account activity.

The investigation identified four notable patterns involving repeated failed logins followed by success, cross-country authentication, unusual login hours, and multiple-account login attempts from a single IP address.

The exercise emphasized evidence-based analysis, cautious interpretation, documentation, and appropriate escalation rather than assuming that unusual activity automatically indicates a confirmed compromise.
