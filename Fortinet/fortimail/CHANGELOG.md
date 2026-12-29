# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.2] - 2026-12-28

### Changed

- Use `email.to.address` instead of `user.email` in the smart descriptions of SMTP delivery events

### Fixed

- Fix existing ECS fields:
  - `destination.address`: extract the relay hostname when the `ip-pool` or `reply` field is present or when the hostname ends with a dot, and drop that dot, for SMTP delivery events
  - `destination.domain`: extract the relay hostname when the `ip-pool` or `reply` field is present or when the hostname ends with a dot, and drop that dot, for SMTP delivery events
  - `destination.ip`: extract the relay IP address when the `ip-pool` or `reply` field is present or when the relay hostname ends with a dot, for SMTP delivery events
- Fix existing custom fields:
  - `action.properties.delay`: exclude the `(xdelay=...)` suffix, for SMTP delivery events
  - `action.properties.dsn_version`: exclude the `reply` field that follows the DSN code, for SMTP delivery events
  - `action.properties.mailer`: exclude the `pri`, `relay` and `ip-pool` fields that follow the mailer, for SMTP delivery events
  - `action.properties.priority_level_msg`: extract the value when the `ip-pool` or `reply` field is present, for SMTP delivery events
  - `action.properties.relay`: extract the relay when the `ip-pool` or `reply` field is present or when the hostname ends with a dot, and drop that dot, for SMTP delivery events

### Removed

- Remove ECS fields:
  - `user.email`: stop setting it with the recipient of the email, which remains available in `email.to.address`, for SMTP delivery events

## [1.0.1] - 2026-12-28

### Added

- Parse new custom fields:
  - `fortinet.fortimail.disposition`: map from raw field `disposition`

### Fixed

- Fix existing ECS fields:
  - `action.outcome`: set to `failure` when the raw field `disposition` contains `Reject`, `Discard` or `Quarantine`, otherwise to `success` when it contains `Accept`, and to `unknown` for any other value, such as `Delay`, instead of copying its value
  - `event.outcome`: take the normalized value of `action.outcome`

## [1.0.0] - 2024-02-26

### Changed

- Migrate format to Ingest
- Ignore the values `N/A` and `None` that some empty fields can have

### Fixed

- Fix existing ECS fields:
  - `file.size`: parse as an integer instead of a string
  - `http.request.bytes`: parse as an integer instead of a float
- Fix existing custom fields:
  - `action.properties`: build as a dict instead of a list at the parser level (no impact expected)
