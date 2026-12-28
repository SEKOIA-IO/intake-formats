# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.1] - 2026-12-28

### Added

- Parse new custom fields:
  - `fortinet.fortimail.disposition`: map from raw field `disposition`

### Changed

- Smart descriptions: use `email.to.address` instead of `user.email` for the recipient of SMTP delivery events

### Fixed

- Fix existing ECS fields:
  - `action.outcome`: set to `failure` when the raw field `disposition` contains `Reject`, `Discard` or `Quarantine`, otherwise to `success` when it contains `Accept`, and to `unknown` for any other value, such as `Delay`, instead of copying its value
  - `event.outcome`: take the normalized value of `action.outcome`
- SMTP delivery events: support the `ip-pool` and `reply` fields, and relay hostnames with a trailing dot, so that `mailer`, `pri`, `relay` and `dsn` are correctly extracted

### Removed

- SMTP delivery events: stop setting `user.email` with the recipient of the email, which remains available in `email.to.address`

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
