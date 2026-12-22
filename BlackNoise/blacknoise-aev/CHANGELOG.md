# Changelog

All notable changes to this format will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-22

### Added

- Initial version of the BlackNoise AEV intake format, covering adversarial action records (`event.action: simulation_event`) and the indicators of compromise they produce (`event.action: ioc`), correlated through `trace.id`
- Parse new ECS fields:
  - `@timestamp`: map from `start_time`
  - `cloud.account.name`: map from `cloud_target.name`
  - `cloud.provider`: map from `cloud_target.environment`
  - `cloud.region`: map from `cloud_target.region`
  - `destination.ip`: map from `system_target.ip_address`
  - `event.action`: set to `simulation_event` for adversarial actions and `ioc` for indicators
  - `event.category`: set to `intrusion_detection` for adversarial actions and `threat` for indicators
  - `event.code`: map from `event_bn_id`
  - `event.dataset`: set to `blacknoise.simulation` for adversarial actions and `blacknoise.indicator` for indicators
  - `event.end`: map from `end_time`
  - `event.kind`: set to `event` for adversarial actions (`alert` when `exploit_status` is `exploited`) and `enrichment` for indicators
  - `event.module`: set to `blacknoise`
  - `event.outcome`: map from `execution_status`
  - `event.reason`: map from `execution_message`
  - `event.severity`: map from `severity` (`low` to 1, `high` to 3)
  - `event.start`: map from `start_time`
  - `event.type`: set to `info` for adversarial actions and `indicator` for indicators
  - `host.hostname`: map from `system_target.name`
  - `host.ip`: map from `system_target.ip_address`
  - `host.name`: map from `system_target.name`
  - `host.os.type`: map from `system_target.environment`
  - `observer.ip`: map from `attack_vector.ip`
  - `observer.name`: map from `attack_vector.name`
  - `observer.product`: set to `BlackNoise AEV`
  - `observer.type`: set to `sensor`
  - `observer.vendor`: set to `Erium`
  - `rule.description`: map from `description`
  - `rule.id`: map from `event_bn_id`
  - `rule.name`: map from `name`
  - `source.ip`: map from `source`
  - `threat.framework`: set to `MITRE ATT&CK` when `tactic` or `techniques` is present
  - `threat.indicator.file.hash.md5`: map from `value` for `md5` indicators
  - `threat.indicator.file.hash.sha1`: map from `value` for `sha1` indicators
  - `threat.indicator.file.hash.sha256`: map from `value` for `sha256` indicators, and from the hash part of `value` for `filename|sha256` indicators
  - `threat.indicator.file.name`: map from the base name of `value` for `filename`, `download` and `delete` indicators, and of its path part for `filename|sha256` indicators (POSIX and Windows paths)
  - `threat.indicator.file.path`: map from `value` for `filename`, `download` and `delete` indicators, and from its path part for `filename|sha256` indicators, when it carries a directory
  - `threat.indicator.first_seen`: map from `start_time`
  - `threat.indicator.ip`: map from `value` for `ip-src` and `ip-dst` indicators holding a single IPv4 or IPv6 address
  - `threat.indicator.name`: map from `value`
  - `threat.indicator.provider`: set to `BlackNoise AEV`
  - `threat.indicator.type`: map from `type`
  - `threat.indicator.url.domain`: map from `value` for `domain` and `hostname` indicators
  - `threat.indicator.url.full`: map from `value` for `url` indicators
  - `threat.tactic.id`: map from `tactic` (MITRE ATT&CK tactic ID, known tactics only)
  - `threat.tactic.name`: map from `tactic`
  - `threat.technique.id`: map from `techniques` (parent technique IDs, deduplicated)
  - `threat.technique.subtechnique.id`: map from `techniques` (full sub-technique IDs)
  - `trace.id`: map from `execution_id`
- Parse new custom fields:
  - `blacknoise.aev.attack_vector.type`: map from `attack_vector.type`
  - `blacknoise.aev.campaign_id`: map from `campaign_id`
  - `blacknoise.aev.campaign_name`: map from `campaign_name`
  - `blacknoise.aev.cloud_domain_name`: map from `cloud_target.domain_name`
  - `blacknoise.aev.detection_sources`: map from `detection_sources`
  - `blacknoise.aev.detection_status`: map from `detection_status`
  - `blacknoise.aev.detection_time`: map from `detection_time`
  - `blacknoise.aev.execution_status`: map from `execution_status`
  - `blacknoise.aev.exploit_status`: map from `exploit_status`
  - `blacknoise.aev.ioc.category`: map from `category`
  - `blacknoise.aev.ioc.command`: map from `value` for `command` indicators
  - `blacknoise.aev.ioc.mac_address`: map from `value` for `mac-address` indicators
  - `blacknoise.aev.ioc.type`: map from `type`
  - `blacknoise.aev.ip_targets`: map from `ip_targets`
  - `blacknoise.aev.reaction_sources`: map from `reaction_sources`
  - `blacknoise.aev.reaction_time`: map from `reaction_time`
  - `blacknoise.aev.recommendations.sigma_rule`: map from `recommendations.sigma_rule`
  - `blacknoise.aev.recommendations.suricata_rule`: map from `recommendations.suricata_rule`
  - `blacknoise.aev.severity`: map from `severity`
  - `blacknoise.aev.simulation_id`: map from `simulation_id`
  - `blacknoise.aev.stop_time`: map from `stop_time`
  - `blacknoise.aev.target_id`: map from `target_id`
  - `blacknoise.aev.time_offset_in_seconds`: map from `time_offset_in_seconds`
  - `blacknoise.aev.time_to_detect_minutes`: map from `mtt.d.value`
  - `blacknoise.aev.time_to_respond_minutes`: map from `mtt.r.value`
