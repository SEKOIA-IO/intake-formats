# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.9] - 2026-12-30

### Changed

- Extend parsing of existing ECS fields to the Exchange `Send`, `SendAs` and `SendOnBehalf` operations:
  - `email.from.address`: parse `MailboxOwnerUPN` (`Send`), `SendAsUserSmtp` (`SendAs`) or `SendOnBehalfOfUserSmtp` (`SendOnBehalf`)

## [1.0.8] - 2026-12-24

### Added

- Parse new custom fields from the Security & Compliance `EmailSendingLimitExceeded` alert:
  - `office365.alert.external_recipient_count_today`: parse `ExternalRecipientCountToday` from `Data.rs`
  - `office365.alert.internal_recipient_count_today`: parse `InternalRecipientCountToday` from `Data.rs`
  - `office365.alert.last_message_recipient_count`: parse `LastMessageRcptCount` from `Data.rs`
  - `office365.alert.last_message_trace_id`: parse `Last MessagetraceId` from `Data.rs`
- Add a smart description for the Security & Compliance `EmailSendingLimitExceeded` alert

### Changed

- Extend parsing of existing ECS fields to the Security & Compliance `EmailSendingLimitExceeded` alert:
  - `event.reason`: parse the alert description from `Data.ad`
  - `source.ip`: parse `CIP` from `Data.rs` when it is a valid IP address and no other source IP is set

## [1.0.7] - 2026-12-21

### Added

- Parse new ECS fields:
  - `email.bcc.address`: parse `ExchangeMetaData.BCC` from `DlpRuleMatch` events
  - `email.cc.address`: parse `ExchangeMetaData.CC` from `DlpRuleMatch` events
  - `email.from.address`: parse `ExchangeMetaData.From` from `DlpRuleMatch` events
  - `email.subject`: parse `ExchangeMetaData.Subject` from `DlpRuleMatch` events
  - `email.to.address`: parse `ExchangeMetaData.To` from `DlpRuleMatch` events
  - `rule.name`: parse the names of all matched DLP rules from `PolicyDetails` of `DlpRuleMatch` events
  - `rule.ruleset`: parse the names of all matched DLP policies from `PolicyDetails` of `DlpRuleMatch` events
- Parse new custom fields:
  - `office365.audit.endpoint_operation`: parse `EndpointMetaData.EndpointOperation` from `DlpRuleMatch` events
  - `office365.audit.location`: parse the locations where sensitive information was detected from `DlpRuleMatch` events
  - `office365.audit.sensitive_info_type.name`: parse the names of the detected sensitive information types from `DlpRuleMatch` events
- Add smart descriptions for `DlpRuleMatch` events

## [1.0.6] - 2026-11-03

### Fixed

- Fix existing ECS fields:
  - `user.target.name`: stop populating when `TargetUserOrGroupType` is `SecurityGroup` either, since the value is a group, such as the group SharePoint creates for a sharing link (`SLinkClaim.*`), rather than a person

## [1.0.5] - 2026-10-20

### Added

- Parse new custom fields:
  - `office365.exchange.save_to_sent_items`: parse `SaveToSentItems` from Exchange `Send`/`SendAs` events

## [1.0.4] - 2026-08-10

### Added

- Parse new ECS fields: 
  - `email.attachments`: parse attachment names and sizes from `Exchange Item` data, including entries without size metadata
  - `email.to.address`: parse `Exchange Item` recipients into the ECS email recipient address list

### Changed

- Update ECS fields:
  - `email.message_id`: normalize `InternetMessageId` values by removing surrounding angle brackets when present
  - `email.subject`: set the subject only when `Item.Subject` is present to avoid empty or invalid values

## [1.0.3] - 2026-07-03

### Changed

- Parse Microsoft 365 Copilot `CopilotInteraction` audit events (RecordType `261`) from the `Audit.General` feed

### Fixed

- Fix existing ECS fields:
  - `user.target.name`: stop populating when `TargetUserOrGroupType` is `SharePointGroup`, since the value is a SharePoint group name rather than a person

## [1.0.2] - 2023-12-08

### Added

- Improve parsing of Automated Investigation and Response events

## [1.0.1] - 2023-09-28

### Added

- Improve parsing

## [1.0.0] - 2022-06-09

### Added

- Initial version of the format
