# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-29

### Added

- Parse new ECS fields:
  - `event.url`: map from `data.alertUrl` (activity `16000`)
  - `rule.author`: map from `data.userName` in the alerts of custom rules (activities `3608` and `3757`)
- Parse new custom fields:
  - `sentinelone.data.alert.description`
  - `sentinelone.data.alert.detected_at`
  - `sentinelone.data.alert.detection_engine`
  - `sentinelone.data.alert.id`
  - `sentinelone.data.alert.name`
  - `sentinelone.data.alert.product`
  - `sentinelone.data.alert.severity`
  - `sentinelone.data.alert.status`
- Add a smart description for new alerts (activity `16000`)

### Changed

- Extend parsing of existing ECS fields:
  - `event.action`: name the activities `3757` (new alert of a scheduled rule) and `16000` (new alert)

### Fixed

- Fix existing ECS fields:
  - `process.parent.pid`: leave out `0`, sent when no process is involved
  - `process.pid`: leave out `0`, sent when no process is involved
  - `related.user`: stop adding the author of the rule, now in `rule.author`, in the alerts of custom rules (activities `3608` and `3757`)
  - `user.id`: stop setting it with the author of the rule in the alerts of custom rules (activities `3608` and `3757`)
  - `user.name`: stop setting it with the author of the rule, now in `rule.author`, in the alerts of custom rules (activities `3608` and `3757`)
