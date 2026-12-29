# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.7] - 2026-12-28

### Fixed

- Fix existing ECS fields:
  - `destination.user.name`: keep only the login when users are written as `Display Name (login)`, and leave the name empty when there are several users
  - `source.user.name`: keep only the login when users are written as `Display Name (login)`, and leave the name empty when there are several users

## [1.0.6] - 2026-12-21

### Added

- Parse new ECS fields:
  - `dns.question.name`: map from the `dns_domain_name` field (e.g., DNS reputation events)
  - `event.action`: map from the `operation` field of management audit logs (e.g., `Modify Rule` in SmartConsole)
  - `event.duration`: map from the `duration` field or the `Elapsed Time in Seconds` CEF label, converted to nanoseconds
  - `host.mac`: map from the `mac_address` field of remote access logs, normalized to the ECS format
  - `host.os.name`: map from the `os_name` field of remote access logs
  - `host.os.version`: map from the `os_version` field of remote access logs
  - `network.packets`: map from the `packets` field
  - `observer.vendor`: set to `Check Point` for the recognized records
  - `rule.ruleset`: map from the `layer_name` field
  - `source.user.domain`: map from the `sntdom` field, management placeholders such as `SMC User` are ignored
  - `tls.client.server_name`: map from the `sni` field
  - `user.name`: map from the `administrator` field of management audit logs
- Parse new custom fields for management audit logs (e.g., SmartConsole):
  - `checkpoint.audit.fields_changes`: map from the `fieldschanges` field
  - `checkpoint.audit.layer_name`: extract the quoted `Layer Name` value from the `fieldschanges` field, when present
  - `checkpoint.audit.logic_changes`: map from the `logic_changes` field
  - `checkpoint.audit.object_name`: map from the `objectname` field
  - `checkpoint.audit.object_type`: map from the `objecttype` field

### Changed

- Extend parsing of existing ECS fields:
  - `@timestamp`: map from the event time (`createdAt` for Infinity Portal, `time` for Spark Management and syslog, `rt` for CEF when complete) instead of the reception time
  - `action.outcome`: map from `audit_status` or `status` when `outcome` is absent, and set `failure` on `Failed Log In` events
  - `event.reason`: map from the `reason`, `additional_info`, `sensor_alert_message` or `eventData` fields for every event type, and from the `Malware Action` and `Attack Information` CEF labels (which take precedence) for every product (e.g., Anti-Bot, Anti-Virus, Threat Emulation) instead of `SmartDefense` only
  - `event.risk_score`: map from the `Confidence` CEF label for every product (e.g., Anti-Bot, Anti-Virus, Threat Emulation) instead of `SmartDefense` only
  - `log.hostname`: map from the `origin_sic_name` field when `originsicname` is absent (e.g., syslog events), and match the `CN` attribute case-insensitively (e.g., `cn=cp_mgmt` in management logs)
  - `network.bytes`: map from the `bytes` field when `in` and `out` are absent
  - `rule.name`: fallback to the `Threat Prevention Rule Name` CEF label
  - `source.domain`: fallback to the `machine` field of management audit logs
  - `source.user.name`: map from the `user` field of Spark Management logs, keeping the login when present (e.g., `John Doe (jdoe)` to `jdoe`)
  - `threat.software.name`: map from the `Malware Family` CEF label for every product (e.g., Anti-Bot, Anti-Virus, Threat Emulation) instead of `SmartDefense` only
- Extend parsing of existing custom fields:
  - `action.properties.encryption_methods`: parse from CEF events, keys such as `methods:=` are now handled
  - `action.properties.encryption_scheme`: parse from CEF events, keys such as `scheme:=` are now handled
  - `action.properties.icmp_code`: fallback to the `ICMP Code` CEF label
  - `action.properties.icmp_type`: fallback to the `ICMP Type` CEF label
  - `action.properties.ike_ids`: parse from CEF events, keys such as `ike_ids:=` are now handled
  - `action.properties.ike_mode`: parse from CEF events, keys such as `ike:=` are now handled
  - `action.properties.vpn_peer_gateway`: fallback to the `Peer Gateway` CEF label, read from the first record of the raw message when its slot is reused by a later label (e.g., `Rule Name`)
  - `checkpoint.application_name`: map from the `Application Name` CEF label for every product, the CEF header `Name` still takes precedence for Application Control
  - `checkpoint.malware_action_or_attack_information`: map from the `Malware Action` CEF label, or `Attack Information` when absent, for every product instead of `SmartDefense` only
  - `checkpoint.malware_family`: map from the `Malware Family` CEF label for every product instead of `SmartDefense` only
  - `checkpoint.protection_name`: map from the `Protection Name` CEF label for every product instead of `SmartDefense` only, and fallback to the CEF header `Name` of threat prevention events when the label slot is reused by a later label
  - `checkpoint.protection_type`: map from the `Protection Type` CEF label for every product instead of `SmartDefense` only
  - `checkpoint.threat_prevention_rule_id`: map from the `Threat Prevention Rule ID` CEF label for every product instead of `SmartDefense` only
- Add smart descriptions for management audit, Identity Awareness, VPN, remote access, IPS, Threat Prevention and generic traffic events
- Remove artificial test fixtures that were not built from real customer logs, and rename all fixtures after their content

### Fixed

- Fix parsing of messages observed in production:
  - Parse CEF messages with a truncated header, an empty extension or a missing header (fragments starting with `key=value` pairs) instead of failing with a `ValueError`, fragment keys with a leading underscore (e.g., `_tenant_id`) or a trailing colon (e.g., `scheme:=IKE`) included
  - Parse CEF messages with a non-zero version (e.g., `CEF:1.0`, `CEF:11`), including with a duplicated pipe before the vendor (e.g., `CEF:11||Check Point`), or relayed with a syslog prefix
  - Cut concatenated messages before the next CEF record (`#012CEF:`), other `#012` sequences are kept
  - Ignore CEF records whose header vendor is not `Check Point`
  - Stop splitting non-Check Point lines with the DSV parser, now restricted to quoted exports starting with the record number, the date and the time
- Fix existing ECS fields:
  - `action.name`: set from the CEF header of truncated messages, only when the event class ID is an action (e.g., `Drop`)
  - `destination.nat.port`: keep the first numeric token only and ignore service names (e.g., `RADIUS-ACCOUNTING`) to avoid conversion warnings
  - `destination.port`: keep the first numeric token only and ignore service names (e.g., `RADIUS-ACCOUNTING`) to avoid conversion warnings
  - `event.code`: set from the CEF header of truncated messages
  - `event.risk_score`: set only when the `Confidence` CEF label is numeric
  - `network.direction`: normalize to the ECS allowed values (e.g., `Outgoing` to `outbound`) and map from `i_f_dir` as well
  - `observer.product`: set from the CEF header of truncated messages
  - `source.nat.port`: keep the first numeric token only and ignore service names (e.g., `RADIUS-ACCOUNTING`) to avoid conversion warnings
  - `source.port`: keep the first numeric token only and ignore service names (e.g., `RADIUS-ACCOUNTING`) to avoid conversion warnings
  - `url.full`: set only when the `request` field is an absolute URL (scheme at the start of the value), domain-only values are ignored
  - `url.original`: set only when the `request` field is an absolute URL or a request target (e.g., `/index.html`), domain-only values are ignored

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
  - `network.application`: map from the CEF header `Name` of `Application Control` events, only when it strictly matches an allowlist of known application-level protocols
  - `network.bytes`: map from the sum of the `in` and `out` fields of CEF events, when both are present and numeric
  - `network.iana_number`: map from the `proto` field, when numeric
  - `observer.ip`: map from the `origin` field, when it is a valid IP address
  - `observer.product`: map from the CEF header `DeviceProduct`, or the `product` field when absent
- Parse new custom fields:
  - `checkpoint.application_name`: map from the CEF header `Name` of `Application Control` events
- Enrich smart descriptions to cover newly added and extended ECS and custom fields across additional event families
- Complete and harmonize descriptions for all defined custom fields in metadata

### Changed

- Extend parsing of existing ECS fields:
  - `destination.user.name`: fallback to the CN of the `dst_user_dn` field when the direct username is missing, escaped commas in CN values are preserved (e.g., `CN=LAST\,FIRST,...` to `LAST,FIRST`)
  - `log.hostname`: fallback to the CN of the `originsicname` field when the direct hostname is missing, escaped commas in CN values are preserved
  - `rule.name`: fallback to the `Rule Name` CEF label when the `rule_name` field is missing
  - `source.user.name`: fallback to the CN of the `src_user_dn` field when the direct username is missing, escaped commas in CN values are preserved (e.g., `CN=LAST\,FIRST,...` to `LAST,FIRST`)
- Extend parsing of existing custom fields:
  - `action.properties.observer_type`: fallback to the `product` field when the CEF header `DeviceProduct` is missing
  - `action.properties.product`: fallback to the CEF header `DeviceProduct` when the `product` field is missing
  - `action.properties.rule_name`: fallback to the `rule_name` field when the `Rule Name` CEF label is missing
- Fully anonymize all JSON test fixtures under `tests/` and harmonize fixture filenames to consistent `CEF_` and `Syslog_` snake_case families

## [1.0.1] - 2026-08-13

### Added

- Parse new ECS fields for `New Anti Virus` events:
  - `event.reason`: map from the `Malware Action` CEF label, or `Attack Information` when absent
  - `event.risk_score`: map from the `Confidence` CEF label
  - `threat.software.name`: map from the `Malware Family` CEF label
- Parse new custom fields for `New Anti Virus` events:
  - `checkpoint.malware_action_or_attack_information`: map from the `Malware Action` CEF label, or `Attack Information` when absent
  - `checkpoint.malware_family`: map from the `Malware Family` CEF label
  - `checkpoint.protection_name`: map from the `Protection Name` CEF label
  - `checkpoint.protection_type`: map from the `Protection Type` CEF label
  - `checkpoint.threat_prevention_rule_id`: map from the `Threat Prevention Rule ID` CEF label
- Read these labels by name rather than by slot index, since slots may be reordered across events (e.g., `cs1Label` to `csXLabel`, `flexNumber1Label` to `flexNumberXLabel`)
- Restrict this extraction to events with `DeviceProduct=New Anti Virus` to avoid false positives on other events

## [1.0.0] - 2024-02-21

### Changed

- Migrate the parser code

### Fixed

- Fix existing ECS fields:
  - `destination.nat.port`: store as an integer instead of a float
  - `destination.port`: store as an integer instead of a float
  - `network.transport`: always translate numeric protocol values to the protocol name (e.g., `1` to `icmp`)
  - `source.nat.port`: store as an integer instead of a float
  - `source.port`: store as an integer instead of a float
  - `user_agent.device.name`: fully parse the user agent of geo protection logs instead of a partial parsing
  - `user_agent.name`: fully parse the user agent of geo protection logs instead of a partial parsing
  - `user_agent.original`: fully parse the user agent of geo protection logs instead of a partial parsing
  - `user_agent.os.name`: fully parse the user agent of geo protection logs instead of a partial parsing
  - `user_agent.version`: fully parse the user agent of geo protection logs instead of a partial parsing
- Fix existing custom fields:
  - `action.properties`: store as a dictionary instead of a list of objects (no impact expected)
  - `action.properties.encryption_methods`: parse the full value instead of a truncated one (e.g., `ESP: AES-256 + SHA1 + PFS (group 5)` instead of `ESP`)
  - `action.properties.ike_ids`: parse the full value instead of a truncated one
  - `action.properties.ike_mode`: parse the full value instead of a truncated one
  - `action.properties.originsicname`: unescape separators (e.g., `CN=ertfw01,O=foomgmt.foobar.local.zazgch` instead of `CN\=ertfw01,O=foomgmt.foobar.local.zazgch`)
