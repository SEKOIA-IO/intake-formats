# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-11

### Added

- Parse SNMP FRU removal traps, configuration commit operations and `PHCD_TRACE` HTTP responses that previously raised parsing warnings
- Parse new ECS fields:
  - `file.path`: map from the quoted file path of configuration commit operations
  - `http.response.status_code`: map from the status-line code of `PHCD_TRACE` HTTP responses
- Parse new custom fields:
  - `juniper.switches.commit.state`: map from the state of configuration commit operations (e.g. `in progress`)
  - `juniper.switches.fru.contents_index`: map from `jnxFruContentsIndex` in SNMP FRU removal traps
  - `juniper.switches.fru.l1_index`: map from `jnxFruL1Index` in SNMP FRU removal traps
  - `juniper.switches.fru.l2_index`: map from `jnxFruL2Index` in SNMP FRU removal traps
  - `juniper.switches.fru.l3_index`: map from `jnxFruL3Index` in SNMP FRU removal traps
  - `juniper.switches.fru.name`: map from `jnxFruName` in SNMP FRU removal traps
  - `juniper.switches.fru.slot`: map from `jnxFruSlot` in SNMP FRU removal traps
  - `juniper.switches.fru.type`: map from `jnxFruType` in SNMP FRU removal traps

### Changed

- Apply the firewall filter stage (`network`/`info` categorization and `A`/`D`/`R` filter action translation) only to `FW:` events
- Extend parsing of existing ECS fields:
  - `event.action`: map from the FRU trap action and the commit operation action
  - `event.category`: set to `host` for FRU removal, `configuration` for commit operations and `network` for `PHCD_TRACE` HTTP responses
  - `event.type`: set to `change` for FRU removal and commit operations and `info` for `PHCD_TRACE` HTTP responses

### Fixed

- Fix existing ECS fields:
  - `destination.mac`: normalize to the uppercase RFC 7042 notation (e.g. `BA-83-17-63-D5-F7`)
  - `source.mac`: normalize to the uppercase RFC 7042 notation (e.g. `4A-74-92-52-6C-20`)
  - `source.packets`: map from the `(<n> packets)` counter of `FW:` events, previously mapped to `network.packets` although it only counts packets sent from the source to the destination
