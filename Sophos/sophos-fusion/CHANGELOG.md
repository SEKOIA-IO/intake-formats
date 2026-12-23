# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.1] - 2026-12-23

### Added

- Parse new ECS fields:
  - `agent.id`: map from raw field `EntityHost.sensor_id`
  - `agent.type`: map from raw field `EntityHost.sensor_type`
  - `host.ip`: map from raw field `entities.entities`, from the `hostNameAndHostIpAddress:<host>:<ip>` values of the host
  - `host.os.type`: map from raw field `EntityHost.os`, normalized to the ECS OS family (`OS_WINDOWS` or `Windows 11 Enterprise` become `windows`)
  - `process.parent.entity_id`: map from raw field `EntityProcess.process_uuid` of the executing process, or from `EntityProcess.process_correlation_id` when no UUID is sent, when the detection gives an `executes` relationship between two files
  - `process.parent.executable`: map from raw field `EntityProcess.process_image_path` of the executing process, when the detection gives an `executes` relationship between two files
  - `process.parent.hash.md5`: map from raw field `EntityProcess.hash_md5` of the executing process, when the detection gives an `executes` relationship between two files
  - `process.parent.hash.sha1`: map from raw field `EntityProcess.hash_sha1` of the executing process, when the detection gives an `executes` relationship between two files
  - `process.parent.hash.sha256`: map from raw field `EntityProcess.hash_sha256` of the executing process, when the detection gives an `executes` relationship between two files
  - `process.parent.name`: map from raw field `EntityProcess.process_name` of the executing process, when the detection gives an `executes` relationship between two files
  - `process.parent.pid`: map from raw field `EntityProcess.process_id` of the executing process, without the start time suffix, when the detection gives an `executes` relationship between two files
  - `threat.technique.reference`: map from raw field `enrichment_details[].mitre_attack_info.url`
  - `user.target.name`: map from raw field `EntityUser.user_name` of the target user, when the detection also gives a source user
- Parse new custom fields:
  - `sophos.fusion.host.ip_classifications`: map from raw field `EntityIpAddress.ip_classification` of the host IP addresses, without duplicates
  - `sophos.fusion.origin`: map from raw field `metadata.origin`
  - `sophos.fusion.parent_tenant_id`: map from raw field `parent_tenant_id`
  - `sophos.fusion.visibility`: map from raw field `visibility`
- Add tests for process detections and an authentication detection on endpoints

### Changed

- Extend parsing of existing ECS fields:
  - `process.entity_id`: fall back on raw field `EntityProcess.process_correlation_id` when `process_uuid` is not sent
  - `user.domain`: fall back on the domain part of raw field `EntityUser.original_user_name` (`DOMAIN\user`) when `domain_name` is not sent

### Fixed

- Fix existing ECS fields:
  - `destination.ip`: exclude the IP addresses of the host itself, now in `host.ip` (same for the geolocation fields)
  - `file.hash.md5`: take the hash from the same file entity as `file.name`, and fall back on the `EntityFileHash` entities only when no file entity is sent
  - `file.hash.sha1`: take the hash from the same file entity as `file.name`, and fall back on the `EntityFileHash` entities only when no file entity is sent
  - `file.hash.sha256`: take the hash from the same file entity as `file.name`, and fall back on the `EntityFileHash` entities only when no file entity is sent
  - `file.name`: take the executed file when the detection gives an `executes` relationship between two files
  - `file.path`: take the executed file when the detection gives an `executes` relationship between two files
  - `file.size`: take the executed file when the detection gives an `executes` relationship between two files
  - `process.entity_id`: take the executed process when the detection gives an `executes` relationship between two files
  - `process.executable`: take the executed process when the detection gives an `executes` relationship between two files
  - `process.hash.md5`: take the executed process when the detection gives an `executes` relationship between two files
  - `process.hash.sha1`: take the executed process when the detection gives an `executes` relationship between two files
  - `process.hash.sha256`: take the executed process when the detection gives an `executes` relationship between two files
  - `process.name`: take the executed process when the detection gives an `executes` relationship between two files
  - `process.pid`: keep the PID when raw field `process_id` is suffixed with the process start time (`<pid>:<start_time>`)
  - `source.ip`: exclude the IP addresses of the host itself, now in `host.ip` (same for the geolocation fields)

## [1.0.0] - 2026-11-30

### Added

- Add the Sophos Fusion format, for the Security Operations detections collected through the Sophos Detections GraphQL API
- Parse new ECS fields:
  - `@timestamp`
  - `destination.as.number`
  - `destination.domain`
  - `destination.geo.city_name`
  - `destination.geo.country_iso_code`
  - `destination.geo.location.lat`
  - `destination.geo.location.lon`
  - `destination.ip`
  - `email.from.address`
  - `email.to.address`
  - `event.category`
  - `event.end`
  - `event.kind`
  - `event.reference`
  - `event.severity`
  - `event.start`
  - `event.type`
  - `file.hash.md5`
  - `file.hash.sha1`
  - `file.hash.sha256`
  - `file.name`
  - `file.path`
  - `file.size`
  - `host.architecture`
  - `host.hostname`
  - `host.id`
  - `host.mac`
  - `host.name`
  - `host.os.full`
  - `observer.product`
  - `observer.vendor`
  - `organization.id`
  - `organization.name`
  - `process.entity_id`
  - `process.executable`
  - `process.hash.md5`
  - `process.hash.sha1`
  - `process.hash.sha256`
  - `process.name`
  - `process.pid`
  - `registry.path`
  - `rule.description`
  - `rule.id`
  - `rule.name`
  - `rule.version`
  - `source.as.number`
  - `source.geo.city_name`
  - `source.geo.country_iso_code`
  - `source.geo.location.lat`
  - `source.geo.location.lon`
  - `source.ip`
  - `threat.framework`
  - `threat.tactic.name`
  - `threat.technique.id`
  - `threat.technique.name`
  - `url.domain`
  - `url.original`
  - `url.path`
  - `url.port`
  - `url.scheme`
  - `user.domain`
  - `user.id`
  - `user.name`
- Parse new custom fields:
  - `sophos.fusion.confidence`
  - `sophos.fusion.detector.id`
  - `sophos.fusion.detector.name`
  - `sophos.fusion.detector.version`
  - `sophos.fusion.engine.name`
  - `sophos.fusion.engine.version`
  - `sophos.fusion.event_ids`
  - `sophos.fusion.events_count`
  - `sophos.fusion.id`
  - `sophos.fusion.is_mdr`
  - `sophos.fusion.mdr_provider`
  - `sophos.fusion.priority`
  - `sophos.fusion.resolution_reason`
  - `sophos.fusion.scheduled_task.name`
  - `sophos.fusion.sensor_types`
  - `sophos.fusion.service.name`
  - `sophos.fusion.severity.label`
  - `sophos.fusion.severity.score`
  - `sophos.fusion.status`
  - `sophos.fusion.suppressed`
  - `sophos.fusion.tags`
  - `sophos.fusion.threat_score`
  - `sophos.fusion.threat_score_v2`
