# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.6] - 2026-12-16

### Changed

- Extend parsing of existing ECS fields for `SmartConsole` audit logs:
  - `event.action`: map from the CEF `operation` field (e.g., `Modify Rule`)
  - `user.name`: map from the CEF `administrator` field
- Add custom fields for `SmartConsole` audit logs:
  - `checkpoint.audit.fields_changes`: map from the CEF `fieldschanges` field
  - `checkpoint.audit.layer_name`: extract the quoted `Layer Name` value from the CEF `fieldschanges` field, when present
  - `checkpoint.audit.logic_changes`: map from the CEF `logic_changes` field
  - `checkpoint.audit.object_name`: map from the CEF `objectname` field
  - `checkpoint.audit.object_type`: map from the CEF `objecttype` field

## [1.0.5] - 2026-11-23

### Changed

- Extend parsing of existing ECS fields:
  - `event.reason`: map from the `Malware Action` CEF label, or `Attack Information` when absent, for `SmartDefense` (IPS) events
  - `event.risk_score`: map from the `Confidence` CEF label as a number for `SmartDefense` (IPS) events
  - `threat.software.name`: map from the `Malware Family` CEF label, when present, for `SmartDefense` (IPS) events
- Extend parsing of existing custom fields:
  - `checkpoint.malware_action_or_attack_information`: map from the `Malware Action` CEF label, or `Attack Information` when absent, for `SmartDefense` (IPS) events
  - `checkpoint.malware_family`: map from the `Malware Family` CEF label, when present, for `SmartDefense` (IPS) events
  - `checkpoint.protection_name`: map from the `Protection Name` CEF label for `SmartDefense` (IPS) events
  - `checkpoint.protection_type`: map from the `Protection Type` CEF label for `SmartDefense` (IPS) events
  - `checkpoint.threat_prevention_rule_id`: map from the `Threat Prevention Rule ID` CEF label for `SmartDefense` (IPS) events

## [1.0.4] - 2026-11-13

### Changed

- Extend parsing of existing ECS fields:
  - `destination.domain`: fallback to CEF `destination_domain_name` when `dhost` is missing

## [1.0.3] - 2026-09-29

### Fixed

- Fix existing ECS fields:
  - `action.outcome`: map Connectra failed-login `outcome` aliases (`failure`, `failed`, `fail`) to `failure`
  - `event.outcome`: align with the updated `action.outcome` mapping on those Connectra failed-login aliases

## [1.0.2] - 2026-09-01

### Added

- Parse new ECS fields:
  - `network.application` (for `Application Control` events, only when CEF header `Name` strictly matches an allowlist of known application-level protocols)
  - `network.bytes` (for CEF events when both `in` and `out` are present and numeric)
  - `network.iana_number` (when `proto` is numeric)
  - `observer.ip` (when `origin` is a valid IP address)
  - `observer.product`
- Parse new custom fields:
  - `checkpoint.application_name`
- Enrich smart descriptions to cover newly added and extended ECS/custom fields across additional event families
- Complete and harmonize descriptions for all defined custom fields in metadata

### Changed

- Extend existing ECS fields:
  - `destination.user.name` (fallback extraction from `dst_user_dn` CN when direct username is missing)
  - `source.user.name` (fallback extraction from `src_user_dn` CN when direct username is missing)
  - `log.hostname` (fallback extraction from `originsicname` CN when direct hostname is missing)
  - `rule.name` (fallback to CEF `Rule Name` when `rule_name` is missing)
- Extend existing custom fields:
  - `action.properties.observer_type` (fallback to `product` when `DeviceProduct` is missing)
  - `action.properties.product` (fallback to `DeviceProduct` when `product` is missing)
  - `action.properties.rule_name` (fallback to `rule_name` when CEF `Rule Name` is missing)
- Improve DN CN fallback extraction for `source.user.name`, `destination.user.name`, and `log.hostname`:
  - Preserve escaped commas in CN values (for example `CN=LAST\,FIRST,...` -> `LAST,FIRST`)
  - Keep backward-compatible handling of escaped separators in DN strings
- Fully anonymize all JSON test fixtures under `tests/` and harmonize fixture filenames to consistent `CEF_` and `Syslog_` snake_case families

## [1.0.1] - 2026-08-13

### Added

- Parse new ECS fields from `New Anti Virus` events:
  - `event.reason`
  - `event.risk_score`
  - `threat.software.name`
- Parse new custom fields from `New Anti Virus` events:
  - `checkpoint.malware_action_or_attack_information`
  - `checkpoint.malware_family`
  - `checkpoint.protection_name`
  - `checkpoint.protection_type`
  - `checkpoint.threat_prevention_rule_id`
- Parse malware fields from fixed label names (e.g., `Protection Type`, `Protection Name`, `Threat Prevention Rule ID`, `Malware Family`, `Confidence`, `Malware Action`) while tolerating slot reordering across indexes (e.g., `cs1/cs2.../csX`, `cs1Label/cs2Label.../csXLabel`, `flexNumber1/flexNumber2.../flexNumberX`)
- Harden malware extraction filters to target `DeviceProduct=New Anti Virus` and avoid false positives on other events

## [1.0.0] - 2024-02-21

### Changed

- Code migration:

| Before update | After update |
|---|---|
| source.port is a float | source.port is an int |
| source.nat.port is a float | source.nat.port is an int |
| destination.port is a float | destination.port is an int |
| destination.nat.port is a float | destination.nat.port is an int |
| action.properties.originsicname contains escaped separators (ex: CN\\=ertfw01,O=foomgmt.foobar.local.zazgch) | action.properties.originsicname is normalized (ex: CN=ertfw01,O=foomgmt.foobar.local.zazgch) |
| action.properties is a list of objects | action.properties is a dictionary (no impact expected) |
| network.transport may remain a numeric protocol value (ex: 1 => icmp) | network.transport is always translated to protocol string |
| action.properties.encryption_methods, action.properties.ike_ids and action.properties.ike_mode can be truncated | these field values are parsed in full (ex: ESP becomes ESP: AES-256 + SHA1 + PFS (group 5)) |
| user_agent parsing for geo_protection logs is partial | user_agent fields are fully parsed (device/name/original/os/version) |
