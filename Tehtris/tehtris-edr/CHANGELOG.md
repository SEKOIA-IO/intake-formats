# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.1.0] - 2026-12-29

### Added

- Add data sources: `Binary file metadata`, `Loaded DLLs`, `Process command-line parameters`, `Windows Registry` and `Windows event logs`
- Add tests from real events: `HeuristicAlert`, `access_logs`, `criticalVuln`, `eventLog`, `highVuln`, `newHost`, `oletools`, `sandboxAlert` and `usb`
- Parse new ECS fields:
  - `agent.version`
  - `device.manufacturer`
  - `device.product.id`
  - `device.product.name`
  - `device.serial_number`
  - `device.type`
  - `device.vendor.id`
  - `device.vendor.name`
  - `dll.hash.sha256`
  - `dll.name`
  - `dll.path`
  - `file.code_signature.status`
  - `file.code_signature.subject_name`
  - `file.pe.file_version`
  - `file.pe.original_file_name`
  - `file.pe.product`
  - `host.architecture`
  - `host.os.type`
  - `registry.hive`
  - `registry.key`
  - `registry.path`
  - `rule.ruleset`
  - `threat.tactic.id`
  - `threat.tactic.name`
  - `vulnerability.description`
  - `vulnerability.enumeration`
  - `vulnerability.id`
  - `vulnerability.report_id`
  - `vulnerability.scanner.vendor`
  - `vulnerability.severity`
- Parse new custom fields:
  - `tehtris.edr.antivirus.hash_last_update`
  - `tehtris.edr.antivirus.tags`
  - `tehtris.edr.cyberia.confidence`
  - `tehtris.edr.cyberia.confidence_threshold`
  - `tehtris.edr.cyberia.engine_version`
  - `tehtris.edr.device.description`
  - `tehtris.edr.device.install_date`
  - `tehtris.edr.event.alert_type`
  - `tehtris.edr.event.appliance.name`
  - `tehtris.edr.event.correlated_events`
  - `tehtris.edr.event.diagnosis`
  - `tehtris.edr.event.family`
  - `tehtris.edr.event.name`
  - `tehtris.edr.event.submodule`
  - `tehtris.edr.file.macro.first_time_count`
  - `tehtris.edr.file.macro.malicious_count`
  - `tehtris.edr.file.macro.total_count`
  - `tehtris.edr.file.publisher`
  - `tehtris.edr.file.signature_type`
  - `tehtris.edr.file.urls`
  - `tehtris.edr.policy.rule_index`
  - `tehtris.edr.policy.type`
  - `tehtris.edr.policy.uuid`
  - `tehtris.edr.sandbox.score`
  - `tehtris.edr.vulnerability.count.critical`
  - `tehtris.edr.vulnerability.count.high`
  - `tehtris.edr.vulnerability.count.info`
  - `tehtris.edr.vulnerability.count.low`
  - `tehtris.edr.vulnerability.count.medium`
  - `tehtris.edr.vulnerability.plugin_id`
  - `tehtris.edr.vulnerability.task_id`

### Changed

- Extend parsing of existing ECS fields:
  - `agent.id`: map from `uid` or `reportName` when `uuid__` is missing
  - `event.kind`: set to `alert` for `eventLog`
  - `file.directory`: map from `path` when `cmdline` is set
  - `file.name`: map from `path` when `cmdline` is set
  - `file.path`: map from `path` when `cmdline` is set
  - `host.domain`: map from `uid` or `reportName` when `domain__` is missing
  - `host.hostname`: map from `uid` or `reportName` when `hostname__` is missing
  - `host.os.platform`: map from `uid` or `reportName` when `os__` is missing
  - `process.parent.pid`: map from `ppid` when `cmdline` is missing
  - `process.pid`: map from `pid` when `cmdline` is missing
  - `threat.framework`: set for all the events with MITRE ATT&CK data
  - `threat.technique.id`: map from `threat`, `mitreTechs` or `mitre__`
  - `threat.technique.name`: map from `threat` or `mitreTechs`
  - `url.original`: map from the new layout of the `oletools` descriptions
- Extend parsing of existing custom fields:
  - `tehtris.edr.event.location`: map from `location__`
  - `tehtris.edr.event.remediation_status`: map from the `description` of all the events
  - `tehtris.edr.file.macro.behavior_status`: map from the new layout of the `oletools` descriptions
  - `tehtris.edr.file.macro.detection_status`: map from the new layout of the `oletools` descriptions
  - `tehtris.edr.file.macro.sha1`: map from the new layout of the `oletools` descriptions
- Extend the smart descriptions to the new event types

### Fixed

- Fix descriptions of existing custom fields:
  - `tehtris.edr.antivirus.positives`
  - `tehtris.edr.antivirus.total`
  - `tehtris.edr.event.appliance.id`
  - `tehtris.edr.event.egKBId`
  - `tehtris.edr.event.id`
  - `tehtris.edr.event.location`
  - `tehtris.edr.event.remediation_status`
  - `tehtris.edr.event.tag`
  - `tehtris.edr.event.type`
  - `tehtris.edr.file.macro.behavior_status`
  - `tehtris.edr.file.macro.detection_status`
  - `tehtris.edr.file.macro.is_malicious`
  - `tehtris.edr.file.macro.sha1`
  - `tehtris.edr.host.is_server`
  - `tehtris.edr.host.os.architecture`
  - `tehtris.edr.host.os.release`
- Fix existing ECS fields:
  - `event.category`: set to `file` for `oletools`, `host` for `access_logs`, `newHost` and `usb`, `intrusion_detection` for `eventLog`, `vulnerability` for `criticalVuln` and `highVuln`, `registry` for the registry alerts, previously set to `process`
  - `event.type`: set to `change` for the registry alerts, previously set to `info`
  - `process.executable`: map from `path` only when it is the image of the process, not a script, a library, a shortcut or a document
  - `process.name`: map from `path` only when it is the image of the process, not a script, a library, a shortcut or a document
  - `rule.name`: map from the rule of `description` or `matches__`, previously mapped to the policy
- Fix existing custom fields:
  - `tehtris.edr.file.macro.behavior_status`: set to the list of all the behaviors, previously only a string
  - `tehtris.edr.file.macro.sha1`: set to the list of all the hashes, previously only the first one
- Fix the manifest description
- Fix the smart descriptions of the antivirus and PowerShell alerts

## [1.0.0] - 2026-12-29

### Added

- Add tests from real events: `HeuristicAlert`, `antivirusAlert` and `sandboxAlert`

### Changed

- Rename the test fixtures by topic

### Fixed

- Fix existing ECS fields:
  - `file.accessed`: map from `atime`, previously mapped to `file.created`
  - `file.created`: map from `ctime` on Windows, where it is the creation date of the file
  - `file.ctime`: map from `ctime` except on Windows
  - `file.mtime`: map from `mtime`
  - `process.start`: map from `pCreateDatetime`
