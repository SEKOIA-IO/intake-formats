# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.1] - 2026-12-29

### Fixed

- Fix existing ECS fields:
  - `dll.pe.imphash`: leave out hashes made only of zeros, sent when the hash is unknown
  - `file.hash.sha384`: leave out hashes made only of zeros, sent when the hash is unknown
  - `file.hash.sha512`: leave out hashes made only of zeros, sent when the hash is unknown
  - `related.hash`: leave out hashes made only of zeros, sent when the hash is unknown

## [1.0.0] - 2026-12-24

### Added

- Add the VirtualMetric DataStream format, which reads the ECS events that DataStream sends over HTTPS
