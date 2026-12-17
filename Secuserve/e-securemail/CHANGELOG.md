# Changelog

All notable changes to this format will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-09

### Added

- Add the SECUSERVE e-securemail format to parse the filtering verdict and delivery events of the e-securemail email gateway
- Map the filtering action to `event.type` and the delivery status (including `destroyed`) to `event.outcome`
- Add smart descriptions for delivered, undelivered, deferred, blocked, rejected and bounced messages
- Parse new ECS fields:
  - `@timestamp`
  - `destination.domain`
  - `destination.ip`
  - `email.attachments.file.hash.sha1`
  - `email.attachments.file.mime_type`
  - `email.attachments.file.name`
  - `email.attachments.file.size`
  - `email.delivery_timestamp`
  - `email.from.address`
  - `email.local_id`
  - `email.message_id`
  - `email.sender.address`
  - `email.subject`
  - `email.to.address`
  - `error.code`
  - `error.message`
  - `event.action`
  - `event.category`
  - `event.dataset`
  - `event.kind`
  - `event.module`
  - `event.outcome`
  - `event.reason`
  - `event.risk_score`
  - `event.start`
  - `event.type`
  - `network.protocol`
  - `network.transport`
  - `observer.product`
  - `observer.type`
  - `observer.vendor`
  - `source.domain`
  - `source.geo.country_iso_code`
  - `source.ip`
- Parse new custom fields:
  - `secuserve.e_securemail.delivery.info`
  - `secuserve.e_securemail.delivery.status`
  - `secuserve.e_securemail.filter.info`
  - `secuserve.e_securemail.filter.rules`
  - `secuserve.e_securemail.helo_name`
  - `secuserve.e_securemail.message_size`
  - `secuserve.e_securemail.qrcode`
