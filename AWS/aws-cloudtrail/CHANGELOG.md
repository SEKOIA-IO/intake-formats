# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## 2026-12-09

### Added

- Parse `requestParameters` and `responseElements` as structured objects:
    - aws.cloudtrail.request_parameters
    - aws.cloudtrail.response_elements
- The flattened versions (`aws.cloudtrail.flattened.*`) are kept for backward compatibility

## 2026-08-05

### Added

- Parse new custom fields from `userIdentity`:
    - action.properties.userIdentity.inScopeOf.credentialsIssuedTo
    - action.properties.userIdentity.inScopeOf.issuerType
    - aws.cloudtrail.user_identity.inScopeOf.credentialsIssuedTo
    - aws.cloudtrail.user_identity.inScopeOf.issuerType
