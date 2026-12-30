# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Compare the changes with the base of the pull request in the CI, and with the default branch of `origin` elsewhere, instead of always `origin/develop`. `BASE_REF` overrides it

### Fixed

- Fail the tests, the compliance checks and the smart descriptions with `--changes` when the comparison fails, instead of checking nothing or everything

- Link the smart descriptions to the repository that runs the check, instead of always `SEKOIA-IO/intake-formats`

## [1.1.1] - 2026-12-14

### Fixed

- Compare the `message` field in format tests, instead of overwriting `expected.message` with the parsed value, so a parser that alters the raw event is caught

## [1.1.0] - 2026-10-29

### Added

- Allow overriding the format validation endpoint with the `SEKOIA_VALIDATION_URL` environment variable

### Changed

- Compute the files checked by `mise run fix` and `mise run validate` against `origin/develop`, as the CI does
- Run the compliance checks of `mise run validate` with the same options as the CI

### Fixed

- Stop `mise run fix` and `mise run validate` when `origin/develop` is missing, and warn about untracked format files ignored by the checks
- Prevent the linter and `mise run validate` from checking every format when no format changed
- Fail the linter with `--changes` when the diff against `origin/develop` fails, instead of reporting no changes

## [1.0.2] - 2026-10-13

### Fixed

- Accept domain-like anonymized values used in fixtures, including `example.*` subdomains and IP values in domain fields
- Accept additional anonymized username patterns used in fixtures, including user and the Microsoft service principal `Administrator` (`Microsoft.Office.Datacenter.Torus.PowerShellWorker`)
- Prevent pytest from collecting the single smart description CLI utility as a test module
- Prevent pytest from collecting validator utility classes named `Test*` as tests

## [1.0.1] - 2026-08-10

### Fixed

- Fix smart description rendering to handle nested and non-string list values without crashing

## [1.0.0] - 2026-05-21

### Fixed

- Update taxonomy tests to correctly handle module-level and format-level field scopes when checking missing and unused fields, to prevent false failures caused by module-level entries being asserted against format-level files
