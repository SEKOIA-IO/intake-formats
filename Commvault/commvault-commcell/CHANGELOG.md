# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-28

### Added

- Initial version: parse the audit trail, the events and the triggered alerts sent by the Commvault SIEM connector, in the Commvault default syslog format (`Key = {value}` pairs, with or without the `AuditTrail:`, `Events:` or `Alerts:` prefix, and an optional RFC 3164 or RFC 5424 syslog header) and in the webhook JSON format
- Parse new ECS fields:
  - `@timestamp`: map from raw field `Utctimestamp` (`UTC Timestamp` in webhooks), fall back on the local `Audittime`, `Occurrencetime`, `Alerttime` or `Detected time` when it is absent or not an epoch
  - `event.action`: map from raw field `Operation` of the audit trail
  - `event.category`: derive from raw field `Operation` of the audit trail (authentication, iam, configuration, file), from raw field `Eventcode` of the events (file for restore jobs, intrusion detection, authentication for denied log on attempts) and from the alert name and description of the alerts (authentication, intrusion detection)
  - `event.code`: map from raw field `Eventcode` (`Event Code` in webhooks), or from the `Event Code:` label of the alert description
  - `event.dataset`: set to `commvault.audit`, `commvault.event` or `commvault.alert` according to the record type
  - `event.kind`: set to `alert` for the triggered alerts and to `event` otherwise
  - `event.outcome`: derive from raw field `Operation` of the audit trail, from the result reported by the event description (completed, failed, killed, denied) and from the result of login alerts
  - `event.provider`: map from raw field `Program`, or from the `Program:` label of the alert description
  - `event.reason`: map from raw field `Details` of the audit trail (the `reason: [...]` of login failures when present), from raw field `Description` of the events, and from the alert description with whitespace collapsed
  - `event.type`: derive along with `event.category`
  - `event.url`: map from the link of the anomaly alert description
  - `host.name`: map from raw field `Computer` of the events, or from the client named in the alert description
  - `log.level`: map from raw field `Severitylevel`, `Eventseverity`, `Alertseverity` or `Severity`
  - `observer.name`: map from raw field `Commcellname` (`Commcell name` in webhooks)
  - `observer.product`: set to `CommCell`
  - `observer.vendor`: set to `Commvault`
  - `organization.id`: map from raw field `Companyid`
  - `organization.name`: map from raw field `Companyname` (`Company name` in webhooks)
  - `rule.category`: extract the category of the `Type: <category> - <type>` label of the alert description
  - `rule.description`: map from raw field `Alertcriteria`, or extract the `Detected Criteria:` label of the alert description
  - `rule.name`: map from raw field `Alertname` (`Alert name` in webhooks)
  - `source.address`: extract the host of the login and logout details of the audit trail (`host/device`, `Host` or `Machine`)
  - `source.ip`: extract the host of the login and logout details of the audit trail when it is an IP address, IPv4-mapped IPv6 prefix removed
  - `user.domain`: extract the domain of the user along with `user.name`
  - `user.id`: map from raw field `Userid` of the audit trail, unless the login details name another account
  - `user.name`: map from raw field `Username` (`User` in webhooks), take the account named in the details for logins and logouts (e.g., instead of `SystemCreatedAdmin` for an unknown user), and extract the user named in the event and alert descriptions
  - `user.target.domain`: extract the domain of the target user along with `user.target.name`
  - `user.target.email`: extract the `Email` value of the user management details of the audit trail
  - `user.target.full_name`: extract the `Full Name` value of the user management details of the audit trail
  - `user.target.name`: extract the user of the user management details (`User : <name>`), of the security associations (`Security Associations user : [<name>]`) and of the locked account details of the audit trail
  - `user.target.roles`: extract the role granted by the security associations of the audit trail (`Role Name: Set to [<role>]`)
- Parse new custom fields:
  - `commvault.commcell.alert.id`: map from raw field `Alertid` (`Alert Id` in webhooks)
  - `commvault.commcell.alert.type`: map from raw field `Alerttype`, or extract the type of the `Type: <category> - <type>` label of the alert description
  - `commvault.commcell.anomaly.created_files`: extract the `CreatedFileCount` value of the anomaly alert description
  - `commvault.commcell.anomaly.deleted_files`: extract the `DeletedFileCount` value of the anomaly alert description
  - `commvault.commcell.anomaly.modified_files`: extract the `ModifiedFileCount` value of the anomaly alert description
  - `commvault.commcell.anomaly.renamed_files`: extract the `RenamedFileCount` value of the anomaly alert description
  - `commvault.commcell.anomaly.suspicious_files`: extract the `SuspiciousFileCount` value of the anomaly alert description
  - `commvault.commcell.anomaly.type`: extract the `AnomalyType` value of the anomaly alert description, as a label
  - `commvault.commcell.audit.details`: map from raw field `Details` of the audit trail when `event.reason` only holds the reason of a login failure
  - `commvault.commcell.audit.login_interface`: extract the interface of the login details (`logged in from` or `login attempted from`)
  - `commvault.commcell.audit.login_origin`: extract the second value of the login origin of the login details, after the interface (e.g., `LOCAL` in `[[AdminConsole] - [LOCAL]]`)
  - `commvault.commcell.audit.op_id`: map from raw field `Opid` (`OpId` in webhooks)
  - `commvault.commcell.audit.role_change`: extract the raw role change of the security associations (`Role Name: Set to [<role>]` or `Reverted back to original from [<role>]`)
  - `commvault.commcell.audit.username`: map from raw field `Username` (`User` in webhooks) of logins and logouts when `user.name` holds the account named in the details
  - `commvault.commcell.backup_set.name`: extract the `BackupSetName` value of the anomaly alert description
  - `commvault.commcell.event.id`: map from raw field `Eventid` (`Event Id` in webhooks), or from the `Event ID:` label of the alert description
  - `commvault.commcell.job.id`: map from raw field `Jobid` (`Job Id` in webhooks) when not `0`, or extract the job of the description or audit details (`job [<id>]`, `Job ID: <id>`)
  - `commvault.commcell.job.status`: extract the `Status` value of the job alert description
  - `commvault.commcell.subclient.name`: extract the `SubclientName` value of the anomaly alert description
- Add test fixtures from real anonymized syslog and webhook records covering logins, login failures, logouts and denied log on attempts, user creation, update and deletion, role grant and revert, approval requests, schedule, job and disaster recovery backup operations and events, alert, webhook and monitoring policy configuration changes, and triggered job and admin alerts
