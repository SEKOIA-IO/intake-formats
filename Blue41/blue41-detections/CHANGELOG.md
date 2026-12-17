# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.1] - 2026-12-14

### Added

- Parse new custom fields:
  - `blue41.long_message`: map from raw field `long_message`
  - `blue41.short_message`: map from raw field `short_message`
- Add a smart description for detections without `long_message`

### Changed

- Show `blue41.long_message` (detections) or `blue41.short_message` (no-data alerts, generic fallback) instead of `message` in smart descriptions

### Fixed

- Fix existing ECS fields:
  - `message`: keep the raw event instead of overwriting it with raw field `long_message` or `short_message`
- Show the no-data smart description for no-data alerts instead of the generic detection one

## [1.0.0] - 2026-11-09

### Added

- Add the Blue41 Detections and Audit format for detections and platform audit events delivered through HTTPS push.
- Add one built-in detection rule per Blue41 severity.
