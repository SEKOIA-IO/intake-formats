# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Map Keycloak event `username` to ECS `user.name`, independently of `userId`.
- Use `user.name` in login smart descriptions when available.

### Fixed

- Fix existing ECS fields:
  - `event.outcome`: set to `success` on events without `error`
  - `event.type`: set to `start` on successful login events
