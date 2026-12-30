# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.1.1] - 2026-12-29

### Fixed

- Fix existing ECS fields:
  - `file.hash.sha1`: leave out hashes made only of zeros, sent when the hash is unknown
  - `related.hash`: leave out hashes made only of zeros, sent when the hash is unknown

## 2023-10-02 - 1.1.0

### Changed

- Remove beta flag

## 2023-07-19 - 1.0.1

### Added

- add support for new events

### Changed

- Fix support for ip adresses

## 2023-07-10 - 1.0.0

### Added

- initial version of the format
