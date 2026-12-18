# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.7] - 2026-12-18

### Added

- Parse new ECS fields from `DlpRuleMatch` events:
  - `email.bcc.address`: parse `ExchangeMetaData.BCC`
  - `email.cc.address`: parse `ExchangeMetaData.CC`
  - `email.from.address`: parse `ExchangeMetaData.From`
  - `email.subject`: parse `ExchangeMetaData.Subject`
  - `email.to.address`: parse `ExchangeMetaData.To`
  - `rule.name`: parse the names of all matched DLP rules from `PolicyDetails`
  - `rule.ruleset`: parse the names of all matched DLP policies from `PolicyDetails`
- Parse new custom fields from `DlpRuleMatch` events:
  - `office365.audit.endpoint_operation`: parse `EndpointMetaData.EndpointOperation`
  - `office365.audit.location`: parse the locations where sensitive information was detected
  - `office365.audit.sensitive_info_type.name`: parse the names of the detected sensitive information types
- Add smart descriptions for `DlpRuleMatch` events

### Fixed

- Update the expected `user_agent.name` and `user_agent.version` of Microsoft Teams clients in test fixtures

## [1.0.6] - 2026-11-03

### Fixed

- Fix parsing of existing ECS fields:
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

- Fix parsing of existing ECS fields:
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
