# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Regression test for consolidated audit events with empty optional start/end timestamps.
- Parse sudo command records (`actor : PWD=... ; USER=... ; COMMAND=...`) into `user.name`, `user.target.name`, `process.working_directory` and `process.command_line`.

## 2026-07-08 - 1.0.0

### Added

- Initial version of the Nutanix Prism format
