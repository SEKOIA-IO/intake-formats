# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-29

### Fixed

- Fix existing ECS fields:
  - `file.hash.sha1`: leave out hashes made only of zeros, sent when the hash is unknown
  - `process.hash.md5`: leave out hashes made only of zeros, sent when the hash is unknown
  - `process.parent.hash.md5`: leave out hashes made only of zeros, sent when the hash is unknown
  - `related.hash`: leave out hashes made only of zeros, sent when the hash is unknown
- Fix existing custom fields:
  - `sentinelone.data.sourceparentprocessmd5`: leave out hashes made only of zeros, sent when the hash is unknown
  - `sentinelone.data.sourceprocessmd5`: leave out hashes made only of zeros, sent when the hash is unknown
  - `sentinelone.secondaryDescription`: leave out hashes made only of zeros, sent when the hash is unknown
