# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### 2026-12-15 - 1.0.3

#### Changes

- Parse iRule key=value log lines that follow the syslog process header (e.g. `tmm[1234]: Rule … <HTTP_REQUEST>: client_ip=…`)
- Extract `url.original` and `url.path` from the `request` key of iRule key=value lines, map the `event` key to `event.action`, and strip quotes from `user_agent`
- Keep only the path in `url.path` when the iRule `request` key holds an absolute-form target (`GET http://host/path HTTP/1.1`)
- Accept a route domain suffix (`%2`) after IP addresses in tmm connection messages
- Stop classifying tmm messages as APM authentication events (APM events require a `/partition/profile` access profile name)

### 2025-07-17 - 1.0.2

#### Changes

- Update event outcome on Authentication category

### 2023-11-21 - 1.0.1

#### Changes

- Format is migrated
