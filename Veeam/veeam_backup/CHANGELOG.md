# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.3] - 2026-12-10

### Added

- Parse plain-text session logs (job started/stopped and session completed messages):
  - Parse new ECS fields: `@timestamp`, `event.category`, `event.outcome`, `event.reason`, `event.type`, `host.name`, `log.level`, `observer.hostname`
  - Parse new custom fields: `veeam.job.id`, `veeam.job.mode`, `veeam.job.name`

### Fixed

- Accept plain-text messages after the `[origin ...]` block in the transport pattern instead of requiring a key/value payload

## [1.0.2] - 2026-12-02

### Added

- Parse new ECS fields:
  - `log.level`: identify the severity marker (e.g. `[INF]`) sent between the `[origin ...]` block and the key/value payload
- Parse new custom fields:
  - `veeam.job.object_name`: identify the object display name from `<Property internal="Name">` in `ChangesXML`

### Fixed

- Isolate `ChangesXML` from the key/value payload before KV parsing so the `id=` inside the XML is no longer treated as a new key
- Accept an optional severity marker (e.g. `[INF]`) between the `[origin ...]` block and the key/value payload in the transport pattern
- Fix existing custom fields:
  - `veeam.job.object`: extract the object ID from `<object id="...">` instead of the truncated `<changes><object` value, keep non-XML values as-is, and leave it unset when the XML has no object ID

## [1.0.1] - 2026-10-23

### Added

- Parse new ECS fields:
  - `observer.hostname`: identify the Veeam backup server host from `VbrHostName`
  - `observer.version`: identify the Veeam Backup & Replication version from `VbrVersion`

### Fixed

- Ensure `DateTime` is parsed reliably without `parsed_date` errors:
  - unwrap JSON-encapsulated syslog events before KV parsing
  - strip optional syslog/origin prefixes with a dedicated transport grok stage
  - feed the extracted bracket payload to KV/date parsing
