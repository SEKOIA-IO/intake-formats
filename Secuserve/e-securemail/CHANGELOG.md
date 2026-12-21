# Changelog

All notable changes to this format will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-21

### Added

- Parse new ECS fields:
  - `@timestamp`: map from raw field `stamp_filter`
  - `destination.domain`: map from raw field `delivery_to_name`
  - `destination.ip`: map from raw field `delivery_to_ip`
  - `email.attachments.file.hash.sha1`: map from raw field `message_parts[].sha1` (named parts only)
  - `email.attachments.file.mime_type`: map from raw field `message_parts[].content_type` (named parts only)
  - `email.attachments.file.name`: map from raw field `message_parts[].name`
  - `email.attachments.file.size`: map from raw field `message_parts[].size` (named parts only)
  - `email.delivery_timestamp`: map from raw field `stamp_delivery` for delivered messages
  - `email.from.address`: map from raw field `header_from`
  - `email.local_id`: map from raw field `message_id` when it holds the internal Secumail-id
  - `email.message_id`: map from raw field `message_id` when it holds the RFC 5322 Message-ID
  - `email.sender.address`: map from raw field `sender`
  - `email.subject`: map from raw field `subject`
  - `email.to.address`: map from raw field `recipient`
  - `error.code`: map from raw field `delivery_info` (SMTP reply code of failed deliveries)
  - `error.message`: map from raw field `delivery_info` for failed deliveries
  - `event.action`: map from raw field `action`
  - `event.category`: set to `email` and `network`
  - `event.dataset`: set to `secuserve.mail`
  - `event.end`: map from raw field `stamp_delivery`
  - `event.kind`: set to `event`
  - `event.module`: set to `e-securemail`
  - `event.outcome`: map from raw field `delivery_status` (including `destroyed`)
  - `event.reason`: map from raw field `verdict`
  - `event.risk_score`: map from raw field `antispam_score`
  - `event.start`: map from raw field `stamp_queued`
  - `event.type`: map from raw field `action`
  - `network.protocol`: set to `smtp`
  - `network.transport`: set to `tcp`
  - `observer.product`: set to `e-securemail`
  - `observer.type`: set to `email-gateway`
  - `observer.vendor`: set to `SECUSERVE`
  - `source.domain`: map from raw field `client_name`
  - `source.geo.country_iso_code`: map from raw field `client_country`
  - `source.ip`: map from raw field `client_ip`
  - `threat.software.name`: map from raw field `filter_info` for virus verdicts
- Parse new custom fields:
  - `secuserve.e_securemail.delivery.info`: map from raw field `delivery_info`
  - `secuserve.e_securemail.delivery.status`: map from raw field `delivery_status`
  - `secuserve.e_securemail.filter.info`: map from raw field `filter_info`
  - `secuserve.e_securemail.filter.rules`: map from raw field `filter_info` (rule names of the `RULE=score` tokens)
  - `secuserve.e_securemail.helo_name`: map from raw field `helo_name`
  - `secuserve.e_securemail.message_size`: map from raw field `message_size`
  - `secuserve.e_securemail.qrcode`: map from raw field `message_parts[].qrcode`
- Add the SECUSERVE e-securemail format to parse the filtering verdict and delivery events of the e-securemail email gateway
- Add smart descriptions for delivered, undelivered, deferred, blocked, rejected and bounced messages, and for sending servers that disconnected before transmitting the message
