# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Add custom field `fortinet.fortimail.disposition`: the original disposition of the email

### Changed

- `event.outcome` and `action.outcome` are now `success`, `failure` or `unknown` instead of the original disposition:

| Disposition                                       | Outcome   |
| ------------------------------------------------- | --------- |
| contains `Reject`, `Discard` or `Quarantine`      | `failure` |
| contains `Accept` (and none of the previous ones) | `success` |
| any other value, such as `Delay`                  | `unknown` |

## 2024-02-26 - 1.0.0

### Added

- Migrate format to Ingest

| Before the update                                                            | After the update                    |
| ---------------------------------------------------------------------------- | ----------------------------------- |
| some empty fields can have the values `N/A` or `None`                        | these values are now ignored        |
| (no impact expected) at the parser level `action.properties` is of type list | `action.properties` is of type dict |
| `file.size` is a string                                                      | `file.size` is an int               |
| `http.request.bytes` is a float                                              | `http.request.bytes` is an int      |
