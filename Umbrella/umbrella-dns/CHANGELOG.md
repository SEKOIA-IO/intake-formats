# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Populate `host.name` and `host.hostname` from AD Computers or Roaming Computers identities, preserving their positions and empty entries. The hostname is also included in `related.hosts`.
- Extract Sites, Networks and Internal Networks identities into `umbrella.site` and `umbrella.network`.
- Ignore empty identity values and lists with different lengths when extracting computer, site and network identities.

## 2024-03-04 - 1.0.0

### Added

- Migrate format to Ingest
