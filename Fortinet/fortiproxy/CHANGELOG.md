# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- `event.outcome` and `action.outcome` of `type=event` logs: `success` or `failure` from the `status` field, and `failure` for the actions ending with `-fail` (e.g., `ssl-login-fail`)
