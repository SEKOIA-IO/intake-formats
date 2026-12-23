# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## 2026-12-22 - 1.1.0

### Changed

- Parse the fixed columns separately from the request so that requests containing commas or `, ` (e.g. exploitation attempts) are no longer truncated in `url.path`

### Added

- Preserve the raw request portion (target and parameters) in `microsoft.iis.request`
- Map the request parameters to `url.query`
- Add tests for an exploitation attempt and a request containing separators

## 2023-12-01 - 1.0.0

### Added

- initial version of the format
