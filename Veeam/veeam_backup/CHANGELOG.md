# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.3] - 2026-12-16

### Added

- Parse plain-text session logs (job started/stopped and session completed messages)
- Parse new ECS fields:
  - `event.outcome`: set to `failure` when the job result (`is <status> with <result>`) or the session status (`has been <status>`) is `error`, `errors` or `failed`, and to `success` when it is `success`, `completed` or `finished`
- Parse new custom fields:
  - `veeam.job.mode`: map from the backup mode in parentheses (`Session <name> (<mode>)`)

### Changed

- Extend parsing of existing ECS fields to session logs:
  - `@timestamp`: map from the syslog header timestamp when present
  - `event.category`: set to `process` for job and session messages
  - `event.reason`: map from the plain-text message after the `[origin ...]` block
  - `event.type`: map from the job or session status (`started` to `start`; any other status to `end`)
  - `host.ip`: map from the VM name (`VM (<name>)`) when it is an IP address
  - `host.name`: map from the VM name (`VM (<name>)`) when it is not an IP address
  - `log.level`: map from the syslog priority of plain-text messages
  - `observer.hostname`: map from the syslog header hostname
- Extend parsing of existing custom fields to session logs:
  - `veeam.job.id`: map from the trailing `ID:` UUID of job messages
  - `veeam.job.name`: map from the job name (`VM backup job "<name>"` or `Session <name>`)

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
