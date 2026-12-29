# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.1] - 2026-12-29

### Added

- Add tests from real events: traffic logs with a client input, `Unknown` or `none` as user

### Fixed

- Fix existing ECS fields:
  - `http.response.status_code`: ignore raw field `http_retcode` when it is `unknown`, which raised a parsing warning
  - `user.domain`: do not map from raw field `user_name` for traffic logs, as it can be any client input (value still available in `url.username`)
  - `user.email`: do not map from raw field `user_name` for traffic logs, as it can be any client input (value still available in `url.username`)
  - `user.name`: do not map from raw field `user_name` for traffic logs, as it can be any client input (value still available in `url.username`), and ignore raw fields `user` and `user_name` when they are empty, `none` or `Unknown`

## [1.0.0] - 2024-03-11

### Fixed

- Fix existing ECS fields:
  - `http.request.bytes`: set type to `int`, previously `float`
  - `http.request.method`: keep set to `GET` (no impact expected)
  - `http.response.bytes`: set type to `int`, previously `float`
  - `source.port`: set type to `int`, previously `float`
- Fix existing custom fields:
  - `action.properties`: set type to `dict`, previously `list[dict]` (no impact expected)
