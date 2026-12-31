# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- APM events: extract `user.name` and `user.domain` from failed authentications (`authentication with '<name>' failed`)

### Fixed

- APM events: set `event.outcome` to `unknown` when the username is submitted on the logon page (`Username '<name>'`), as no authentication has happened yet
- APM events: set `event.outcome` of authentications from the result that follows the username, and to `unknown` when no result is recognized

### 2025-07-17 - 1.0.2

#### Changes

- Update event outcome on Authentication category

### 2023-11-21 - 1.0.1

#### Changes

- Format is migrated
