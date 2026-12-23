# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-16

### Fixed

- Fix existing ECS fields:
  - `host.domain`: map from the labels of raw field `deviceDnsName` that follow the first one, when there are any
  - `host.name`: map from the first label of raw field `deviceDnsName` instead of the full FQDN, so that events match the host assets, which carry the short hostname, and an IP address is kept whole
