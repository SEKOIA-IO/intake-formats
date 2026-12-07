# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.1] - 2026-12-02

### Fixed

- Fix existing ECS fields that raised a parsing warning on the `-` placeholder:
  - `http.response.body.bytes`
  - `http.response.bytes`
  - `http.response.status_code`
  - `network.bytes`
  - `network.forwarded_ip`
  - `observer.ip`
  - `source.ip`
  - `url.port`
- Fix existing custom fields that raised a parsing warning on the `-` placeholder:
  - `akamai.datastream2.billing_region`
  - `akamai.datastream2.cache_status`
  - `akamai.datastream2.dns_lookup_time_ms`
  - `akamai.datastream2.last_byte`
  - `akamai.datastream2.max_age_sec`
  - `akamai.datastream2.object_size`
  - `akamai.datastream2.overhead_bytes`
  - `akamai.datastream2.request_end_time_ms`
  - `akamai.datastream2.tls_overhead_time_ms`
  - `akamai.datastream2.transfer_time_ms`
  - `akamai.datastream2.turn_around_time_ms`
  - `akamai.datastream2.uncompressed_size`
  - `akamai.datastream2.version`

## [1.0.0] - 2026-10-23

### Changed

- Map `bytes` to `http.response.bytes`
- Remove beta flag
- Add `automation_module_uuid` parameter in the manifest file

### Fixed

- Fix source IP mapping (`cliIP` field name)
- Fix `akamai.datastream2.security_rules` and `akamai.datastream2.cache_status` filters
- Fix TLS version extraction
