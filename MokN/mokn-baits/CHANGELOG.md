# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.1.0] - 2026-12-11

### Added

- Parse `mokn.credential_checks.status` from the raw field `credential_checks[].status` (results of the credential checks performed by MokN agents)
- Add `mokn.has_password` to indicate whether a password was submitted on the bait, without adding a normalized password field (the raw message still contains the submitted password)

### Fixed

- Quote `event.severity` values in the parser to comply with the intake format schema

## [1.0.0]

### Added

- Add MokN bait login attempt intake.
