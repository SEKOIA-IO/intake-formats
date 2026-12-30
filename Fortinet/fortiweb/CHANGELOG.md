# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.1.0] - 2026-12-30

### Added

- Add tests from real events: attack logs in JSON (Protected Hostnames, HTTP Protocol Constraints, Signature Detection, Known Bots Detection), system and admin events in JSON, admin event in key=value with HTML in the message
- Parse new ECS fields:
  - `@timestamp`: map from raw field `eventtime`, or `date_time`, or `date` and `time` when `timezone` and `timezone_dayst` give the same offset
  - `destination.bytes`: map from raw field `obytes`
  - `destination.nat.ip`: map from raw field `trans_dst`
  - `destination.nat.port`: map from raw field `trans_dst_port`
  - `event.code`: map from raw field `log_id` or `logid`
  - `event.risk_score`: map from raw field `threat_weight`
  - `network.transport`: map from raw field `proto`, with the numbers `1`, `6` and `17` translated to `icmp`, `tcp` and `udp`
  - `observer.name`: map from raw field `devname`
  - `observer.product`: set to `FortiADC` when raw field `subtype` starts with `slb_` or `device_id` starts with `FADV`, `FortiWeb` otherwise
  - `observer.serial_number`: map from raw field `device_id` or `devid`
  - `observer.type`: set to `load-balancer` when raw field `subtype` starts with `slb_` or `device_id` starts with `FADV`, `waf` otherwise
  - `observer.vendor`: set to `Fortinet`
  - `rule.category`: map from raw field `signature_subclass`
  - `rule.id`: map from raw field `sigid` or `signature_id`
  - `source.bytes`: map from raw field `ibytes`
  - `source.nat.port`: map from raw field `trans_src_port`
  - `tls.client.subject`: map from raw field `x509_cert_subject`
  - `tls.version`: map from raw field `service` when it contains a TLS version (e.g. `https/tls1.3`)
  - `tls.version_protocol`: set to `tls` when raw field `service` contains a TLS version
  - `url.full`: build from raw fields `service`, `http_host`, `http_url` and `http_qry`
  - `url.original`: map from raw field `http_url`
  - `url.port`: derive from `url.full`
  - `url.query`: map from raw field `http_qry`, or from the query string of `http_url`
  - `url.scheme`: derive from `url.full`
  - `user.group.name`: map from raw field `usrgrp`
  - `vulnerability.id`: map from raw field `signature_cve_id` when it is a CVE
- Parse new custom fields:
  - `fortiweb.attack.main_type`: map from raw field `main_type`
  - `fortiweb.attack.match_location`: map from raw field `match_location`
  - `fortiweb.attack.matched_field`: map from raw field `matched_field`
  - `fortiweb.attack.matched_pattern`: map from raw field `matched_pattern` when `matched_field` has a value
  - `fortiweb.attack.owasp_api_top10`: map from raw field `owasp_api_top10`
  - `fortiweb.attack.owasp_top10`: map from raw field `owasp_top10`
  - `fortiweb.attack.sub_type`: map from raw field `sub_type`, or `subtype` when `main_type` has a value
  - `fortiweb.attack.threat_level`: map from raw field `threat_level`
  - `fortiweb.client.history_threat_weight`: map from raw field `history_threat_weight`
  - `fortiweb.client.ja4`: map from raw field `ja4`
  - `fortiweb.client.level`: map from raw field `client_level`
  - `fortiweb.real_server.name`: map from raw field `real_server`
  - `fortiweb.server_pool.name`: map from raw field `server_pool_name`
  - `fortiweb.session.id`: map from raw field `http_session_id`

### Changed

- Parse logs in JSON, in addition to key=value: existing ECS and custom fields are mapped from the same raw fields in both syntaxes
- Extend parsing of existing ECS fields:
  - `source.ip`: map from raw field `original_src` even when `src` is missing
  - `source.nat.ip`: map from raw field `trans_src`, unless `original_src` and `src` are both present and different
- Extend parsing of existing custom fields:
  - `action.properties.severity`: map from raw field `severity_level` when `severity` is missing
- Add smart descriptions for attack, admin and system events, and for traffic logs without a status code
- Describe the existing custom fields in `_meta/fields.yml`
- Replace the logo

### Fixed

- Ignore placeholders `none`, `N/A` and `unknown`, whatever the case, and empty values in all fields
- Do not read the HTML attributes of raw field `msg`, nor the content of a request, as the main fields of the log (type, action, policy, severity, device...)
- Fix existing ECS fields:
  - `destination.ip`: ignore values that are not an IP or that come from the content of a payload or message
  - `destination.port`: ignore values that are not a valid port or that come from the content of a payload or message
  - `event.action`: ignore raw field `action` when it is a placeholder
  - `event.message`: keep the whole raw field `msg` when it contains double quotes, previously cut at the first one
  - `event.reason`: ignore raw field `trigger_policy` when it is a placeholder
  - `http.request.referrer`: ignore raw fields `http_refer` and `http_referer` when they are a placeholder
  - `source.ip`: ignore values that are not an IP or that come from the content of a payload or message
  - `source.nat.ip`: ignore values that are not an IP or that come from the content of a payload or message
  - `source.port`: ignore values that are not a valid port or that come from the content of a payload or message
  - `url.username`: ignore raw field `user_name` when it is a placeholder
  - `user_agent.original`: ignore raw fields `http_agent` and `user_agent` when they are a placeholder
- Fix existing custom fields:
  - `action.outcome_reason`: ignore raw field `reason` when it is a placeholder

## [1.0.7] - 2026-12-29

### Added

- Add tests from real events: traffic logs with a client input, `Unknown` or `none` as user

### Fixed

- Fix existing ECS fields:
  - `http.response.status_code`: ignore raw field `http_retcode` when it is `unknown`, which raised a parsing warning
  - `user.domain`: do not map from raw field `user_name` for traffic logs, as it can be any client input (value still available in `url.username`)
  - `user.email`: do not map from raw field `user_name` for traffic logs, as it can be any client input (value still available in `url.username`)
  - `user.name`: do not map from raw field `user_name` for traffic logs, as it can be any client input (value still available in `url.username`), and ignore raw fields `user` and `user_name` when they are empty, `none` or `Unknown`

## [1.0.6] - 2026-04-08

### Fixed

- Fix existing ECS fields:
  - `source.ip`: map from raw field `original_src` only when raw field `src` has a value
  - `source.nat.ip`: map from raw field `src`, previously equal to `source.ip`

## [1.0.5] - 2026-03-05

### Added

- Add a test for a traffic log forwarded by a proxy
- Parse new ECS fields:
  - `source.nat.ip`: map from the address of the proxy when raw field `original_src` holds a different client address

### Changed

- Extend parsing of existing ECS fields:
  - `source.ip`: map from raw field `original_src` when it is present

## [1.0.4] - 2025-10-31

### Added

- Add a generic smart description based on `event.message`
- Add a test for an `anomaly` event
- Parse new custom fields:
  - `fortiweb.attack.id`: map from raw field `attackid`
  - `fortiweb.attack.name`: map from raw field `attack`
  - `fortiweb.policy.id`: map from raw field `policyid`
  - `fortiweb.policy.type`: map from raw field `policytype`

### Changed

- Extend parsing of existing ECS fields:
  - `destination.ip`: fall back on raw field `dstip`
  - `destination.port`: fall back on raw field `dstport`
  - `source.ip`: fall back on raw field `srcip`
  - `source.port`: fall back on raw field `srcport`

## [1.0.3] - 2025-07-29

### Added

- Add a test for a traffic log with raw field `http_referer`

### Fixed

- Fix existing ECS fields:
  - `http.request.referrer`: fall back on raw field `http_referer`

## [1.0.2] - 2025-06-25

### Added

- Add a smart description for attack logs with a device and a severity
- Add a test for an attack log
- Parse new custom fields:
  - `action.properties.service`: map from raw field `service`
  - `action.properties.severity`: map from raw field `severity`

### Changed

- Extend parsing of existing ECS fields:
  - `user_agent.original`: fall back on raw field `user_agent`

## [1.0.1] - 2024-06-18

### Added

- Add smart descriptions for system events and for threats detected for a user
- Add a test for an attack log
- Parse new ECS fields:
  - `url.domain`: map from raw field `http_host`
  - `url.registered_domain`: derive from `url.domain`
  - `url.subdomain`: derive from `url.domain`
  - `url.top_level_domain`: derive from `url.domain`
  - `user.domain`: map from raw field `user_name` when it is an email address
  - `user.email`: map from raw field `user_name` when it is an email address
  - `user.id`: map from raw field `user_id`
- Parse new custom fields:
  - `action.properties.cat`: map from raw field `cat`

### Changed

- Extend parsing of existing ECS fields:
  - `source.ip`: fall back on raw field `src_ip`
  - `user.name`: fall back on raw field `user_name`, without the domain when it is an email address

## [1.0.0] - 2024-04-18

### Changed

- Migrate the parser code

### Fixed

- Fix existing ECS fields:
  - `http.request.bytes`: set type to `int`, previously `float`
  - `http.request.method`: keep set to `GET` (no impact expected)
  - `http.response.bytes`: set type to `int`, previously `float`
  - `source.port`: set type to `int`, previously `float`
- Fix existing custom fields:
  - `action.properties`: set type to `dict`, previously `list[dict]` (no impact expected)
