# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- `@timestamp`: map from raw field `EdgeStartTimestamp` when raw field `datetime` is missing

### Fixed

- `cloudflare.BotTags`: change the type from `object` to `keyword`, as a non-empty list dropped all the `cloudflare.*` fields
- `event.start` and `event.end`: support raw fields `EdgeStartTimestamp` and `EdgeEndTimestamp` in RFC 3339 format
