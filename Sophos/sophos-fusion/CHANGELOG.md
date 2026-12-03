# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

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
