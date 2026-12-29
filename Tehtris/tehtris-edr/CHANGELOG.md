# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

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
