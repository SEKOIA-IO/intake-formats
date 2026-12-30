# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.6] - 2026-12-30

### Changed

- Rename test fixtures by topic (`test_<topic>_00X.json`)

### Fixed

- Fix existing ECS fields:
  - `user_agent.original`: map from raw field `httpRequest.userAgent` instead of `httpRequest.UserAgent`, which does not exist in the logs

## [1.0.5] - 2026-08-13

### Fixed

- Fix existing ECS fields:
  - `event.outcome`: set to `failure` when raw field `jsonPayload.enforcedSecurityPolicy.outcome` is `DENY`, to `success` when it is `ACCEPT` and to `unknown` otherwise, instead of copying the raw value

## [1.0.4] - 2025-03-12

### Added

- Add `automation_connector_uuid` parameter in the manifest file

## [1.0.3] - 2025-02-18

### Changed

- Remove beta flag

## [1.0.2] - 2024-12-18

### Added

- Add `automation_module_uuid` parameter in the manifest file

## [1.0.1] - 2024-11-05

### Changed

- Stop raising an error when raw field `httpRequest.remoteIp` does not match the expected IP address pattern

## [1.0.0] - 2024-08-27

### Added

- Add the initial parser for Google Cloud Load Balancing logs
- Add smart descriptions
