# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.6] - 2026-12-30

### Added

- Parse new ECS fields:
  - `destination.port`: map from the port of raw field `httpRequest.serverIp`, when present
  - `event.dataset`: set to `http_requests` for HTTP request logs
  - `event.duration`: map from raw field `httpRequest.latency`, converted to nanoseconds
  - `event.kind`: set to `event`
  - `event.reason`: map from raw field `jsonPayload.statusDetails`, or `jsonPayload.proxyStatus` when it is missing
  - `http.request.bytes`: map from raw field `httpRequest.requestSize`
  - `http.response.bytes`: map from raw field `httpRequest.responseSize`
  - `http.version`: map from raw field `httpRequest.protocol`
  - `log.level`: map from raw field `severity`
  - `network.name`: map from raw field `resource.labels.network_name`
  - `observer.product`: set to `Cloud Load Balancing`
  - `observer.type`: set to `proxy` for HTTP request logs
  - `observer.vendor`: set to `Google`
  - `rule.ruleset`: map from raw field `jsonPayload.enforcedSecurityPolicy.name`
  - `source.as.number`: map from raw field `jsonPayload.securityPolicyRequestData.remoteIpInfo.asn`
  - `source.geo.country_iso_code`: map from raw field `jsonPayload.securityPolicyRequestData.remoteIpInfo.regionCode`
  - `span.id`: map from raw field `spanId`
  - `tls.cipher`: map from raw field `jsonPayload.tls.cipher`
  - `tls.client.ja3`: map from raw field `jsonPayload.securityPolicyRequestData.tlsJa3Fingerprint`
  - `tls.version`: map from raw field `jsonPayload.tls.protocol`
  - `tls.version_protocol`: set to `tls` when raw field `jsonPayload.tls.protocol` is a TLS version
  - `trace.id`: map from the last segment of raw field `trace`
- Parse new custom fields:
  - `google_cloud_load_balancing.backend_target_project_number`: map from raw field `jsonPayload.backendTargetProjectNumber`
  - `google_cloud_load_balancing.proxy_status`: map from raw field `jsonPayload.proxyStatus`
  - `google_cloud_load_balancing.rate_limit.key`: map from raw field `jsonPayload.enforcedSecurityPolicy.rateLimitAction.key`
  - `google_cloud_load_balancing.rate_limit.outcome`: map from raw field `jsonPayload.enforcedSecurityPolicy.rateLimitAction.outcome`
  - `google_cloud_load_balancing.resource.labels.backend_service_name`: map from raw field `resource.labels.backend_service_name`
  - `google_cloud_load_balancing.resource.labels.backend_target_name`: map from raw field `resource.labels.backend_target_name`
  - `google_cloud_load_balancing.resource.labels.forwarding_rule_name`: map from raw field `resource.labels.forwarding_rule_name`
  - `google_cloud_load_balancing.resource.labels.target_proxy_name`: map from raw field `resource.labels.target_proxy_name`
  - `google_cloud_load_balancing.resource.labels.url_map_name`: map from raw field `resource.labels.url_map_name`
  - `google_cloud_load_balancing.resource.type`: map from raw field `resource.type`
- Add smart descriptions for denied requests and for requests without a security policy

### Changed

- Extend parsing of existing ECS fields:
  - `cloud.region`: map from raw field `resource.labels.region` of regional load balancers
  - `destination.ip`: support a port in raw field `httpRequest.serverIp`
- Rename test fixtures by topic (`test_<topic>_00X.json`)

### Fixed

- Fix existing ECS fields:
  - `event.outcome`: set to `success` instead of `unknown` when raw field `jsonPayload.enforcedSecurityPolicy.outcome` is `EXEMPT`
  - `source.geo.region_iso_code`: stop mapping raw field `regionCode`, which holds a country code and was read from a path that does not exist in the logs (value now available in `source.geo.country_iso_code`)
  - `user_agent.original`: map from raw field `httpRequest.userAgent` instead of `httpRequest.UserAgent`, which does not exist in the logs
- Fix existing custom fields:
  - `google_cloud_load_balancing.statusDetails`: map from raw field `jsonPayload.statusDetails` instead of `jsonPayload.enforcedSecurityPolicy.statusDetails`, which does not exist in the logs

## [1.0.5] - 2026-08-13

### Fixed

- Fix existing ECS fields:
  - `event.outcome`: set to `failure` when raw field `jsonPayload.enforcedSecurityPolicy.outcome` is `DENY`, to `success` when it is `ACCEPT` and to `unknown` otherwise, instead of copying the raw value

## [1.0.4] - 2025-03-12

### Added

- Add `automation_connector_uuid` parameter in the manifest file

## [1.0.3] - 2025-02-18

### Changed

- Remove beta flag

## [1.0.2] - 2024-12-18

### Added

- Add `automation_module_uuid` parameter in the manifest file

## [1.0.1] - 2024-11-05

### Changed

- Stop raising an error when raw field `httpRequest.remoteIp` does not match the expected IP address pattern

## [1.0.0] - 2024-08-27

### Added

- Add the initial parser for Google Cloud Load Balancing logs
- Add smart descriptions
