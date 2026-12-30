# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.1.0] - 2026-12-29

### Added

- Parse new ECS fields:
  - `cloud.account.id`: map from raw field `detail.recipientAccountId` on AWS CloudTrail events
  - `cloud.region`: map from raw field `detail.awsRegion` on AWS CloudTrail events
  - `dll.hash.md5`: map from raw field `detail.objectFileHashMd5` on module load events
  - `dll.hash.sha1`: map from raw field `detail.objectFileHashSha1` on module load events
  - `dll.hash.sha256`: map from raw field `detail.objectFileHashSha256` on module load events
  - `dll.name`: map from the file name of raw field `detail.objectFilePath` on module load events
  - `dll.path`: map from raw field `detail.objectFilePath` on module load events
  - `email.cc.address`: map from raw field `detail.mailCcAddresses`
  - `email.x_mailer`: map from raw field `detail.mailXMailer`
  - `event.code`: map from raw field `detail.winEventId`
  - `event.outcome`: set to `success` when raw field `detail.actResult` is `Successful`
  - `file.created`: map from raw field `detail.objectFileCreation`
  - `file.hash.md5`: map from raw field `detail.objectFileHashMd5`
  - `file.hash.sha1`: map from raw field `detail.objectFileHashSha1`
  - `file.hash.sha256`: map from raw field `detail.objectFileHashSha256` or `detail.fileHashSha256`
  - `file.mtime`: map from raw field `detail.objectFileModifiedTime`
  - `file.path`: map from raw field `detail.objectFilePath`, `detail.fullPath` or `detail.filePathName`
  - `file.size`: map from raw field `detail.objectFileSize` or `detail.fileSize`
  - `host.mac`: map from raw field `detail.endpointMacAddress`
  - `process.parent.name`: map from raw field `detail.processName` on process creation events, `detail.parentName` on other events
  - `process.start`: map from raw field `detail.objectLaunchTime` on process creation events, `detail.processLaunchTime` on other events
  - `process.user.name`: map from raw field `detail.objectUser` on process creation events, `detail.processUser` on other events
  - `registry.data.strings`: map from raw field `detail.objectRegistryData`
  - `registry.hive`: map from the first part of raw field `detail.objectRegistryKeyHandle`
  - `registry.key`: map from raw field `detail.objectRegistryKeyHandle` without the hive
  - `registry.path`: map from raw fields `detail.objectRegistryKeyHandle` and `detail.objectRegistryValue`
  - `registry.value`: map from raw field `detail.objectRegistryValue`
  - `user.email`: map from raw field `detail.principalName` when it is an email address
  - `user.id`: map from raw field `detail.userId`
  - `user_agent.original`: map from raw field `detail.userAgent` on AWS CloudTrail events
- Parse new custom fields:
  - `process.user.domain`: map from raw field `detail.objectUserDomain` on process creation events, `detail.processUserDomain` on other events
  - `trendmicro.visionone.oat.meta_type`: map from raw field `detail.metaType`
  - `trendmicro.visionone.oat.risk_confidence_level`: map from raw field `detail.riskConfidenceLevel`
  - `trendmicro.visionone.oat.rule_type`: map from raw field `detail.ruleType`
  - `trendmicro.visionone.oat.windows_event.channel`: map from raw field `detail.channel`
- Add smart descriptions for endpoint, malware, account and AWS CloudTrail events
- Add test fixtures from real anonymized events covering process creation, module load, file, network, registry, Windows event, AMSI, malware, suspicious behavior, port scan, AWS CloudTrail and email metadata (IPv6 sender) events

### Changed

- Extend the parsing of existing ECS fields:
  - `cloud.service.name`: map from raw field `detail.cloudAppName` in addition to `cloudAppName`
  - `email.attachments`: map from raw fields `detail.attachmentFileName`, `detail.attachmentMd5`, `detail.attachmentFileHashes` and `detail.attachmentSha256`
  - `email.delivery_timestamp`: map from raw field `detail.rt_utc`
  - `email.from.address`: map from raw field `detail.suser` or `detail.mailFromAddresses`
  - `email.local_id`: map from raw field `detail.msgUuid`
  - `email.message_id`: map from raw field `detail.msgId` or `detail.mailMsgId`
  - `email.subject`: map from raw field `detail.mailMsgSubject`
  - `email.to.address`: map from raw field `detail.duser` or `detail.mailToAddresses`
  - `event.action`: map from raw field `detail.act`, or `detail.eventName` on AWS CloudTrail events
  - `event.category`: set to `email` on email events with fields nested under `detail`
  - `event.provider`: map from raw field `detail.providerName` on Windows events
  - `file.name`: map from the file name of raw field `detail.objectFilePath`
  - `organization.id`: map from raw field `detail.orgId` in addition to `orgId`
  - `rule.ruleset`: map from raw field `detail.policyName` in addition to `policyName`
  - `source.ip`: map from raw field `detail.mailSenderIp`, or `detail.sourceIPAddress` on AWS CloudTrail events
  - `user.name`: map from raw field `detail.principalName` on account events
- Extend the parsing of existing custom fields:
  - `trendmicro.visionone.oat.detectionType`: map from raw field `detail.detectionType` in addition to `detectionType`
  - `trendmicro.visionone.oat.eventId`: map from raw field `detail.eventId` in addition to `eventId`
  - `trendmicro.visionone.oat.eventName`: map from raw field `detail.eventName` in addition to `eventName`
  - `trendmicro.visionone.oat.eventSubName`: map from raw field `detail.eventSubName` in addition to `eventSubName`
- Describe the acting process instead of the target on all events except process creations:
  - `process.command_line`: map from raw field `detail.processCmd` instead of `detail.objectCmd`
  - `process.executable`: map from raw field `detail.processFilePath` instead of `detail.objectFilePath` or `detail.filePathName`
  - `process.hash.md5`: map from raw field `detail.processFileHashMd5` instead of `detail.ObjectFileHashMd5`
  - `process.hash.sha1`: map from raw field `detail.processFileHashSha1` instead of `detail.ObjectFileHashSha1`
  - `process.hash.sha256`: map from raw field `detail.processFileHashSha256` instead of `detail.ObjectFileHashSha256`
  - `process.pid`: map from raw field `detail.processPid` instead of `detail.objectPid`
  - `process.parent.command_line`: map from raw field `detail.parentCmd` instead of `detail.processCmd`
  - `process.parent.executable`: map from raw field `detail.parentFilePath` instead of `detail.processFilePath`
  - `process.parent.hash.md5`: map from raw field `detail.parentFileHashMd5` instead of `detail.processFileHashMd5`
  - `process.parent.hash.sha1`: map from raw field `detail.parentFileHashSha1` instead of `detail.processFileHashSha1`
  - `process.parent.hash.sha256`: map from raw field `detail.parentFileHashSha256` instead of `detail.processFileHashSha256`
  - `process.parent.pid`: map from raw field `detail.parentPid` instead of `detail.processPid`
  - `process.parent.start`: map from raw field `detail.parentLaunchTime` instead of `detail.processLaunchTime`
  - `process.parent.user.domain`: map from raw field `detail.parentUserDomain` instead of `detail.processUserDomain`
  - `process.parent.user.name`: map from raw field `detail.parentUser` instead of `detail.processUser`
  - `process.parent.parent.command_line`: map from raw field `detail.parentCmd` only on process creation events
  - `process.parent.parent.executable`: map from raw field `detail.parentFilePath` only on process creation events
  - `process.parent.parent.hash.md5`: map from raw field `detail.parentFileHashMd5` only on process creation events
  - `process.parent.parent.hash.sha1`: map from raw field `detail.parentFileHashSha1` only on process creation events
  - `process.parent.parent.hash.sha256`: map from raw field `detail.parentFileHashSha256` only on process creation events
  - `process.parent.parent.name`: map from raw field `detail.parentName` only on process creation events
  - `process.parent.parent.pid`: map from raw field `detail.parentPid` only on process creation events
  - `process.parent.parent.start`: map from raw field `detail.parentLaunchTime` only on process creation events
  - `process.parent.parent.user.domain`: map from raw field `detail.parentUserDomain` only on process creation events
  - `process.parent.parent.user.name`: map from raw field `detail.parentUser` only on process creation events

### Fixed

- Fix existing ECS fields:
  - `host.ip`: ignore empty strings in raw field `endpoint.ips`
  - `process.name`: map from raw field `detail.objectName` instead of `detail.processName` on process creation events
  - `threat.tactic.id`: ignore the filters without MITRE ATT&CK value and remove duplicates, and keep raw field `detail.tacticId` when no filter has a tactic
  - `threat.technique.id`: ignore the filters without MITRE ATT&CK value and remove duplicates
  - `threat.technique.subtechnique.id`: ignore the filters without MITRE ATT&CK value and remove duplicates

## [1.0.2] - 2026-12-29

### Added

- Add test fixtures from real anonymized events covering account, data loss prevention, email metadata, suspicious message and web threat detections

### Changed

- Rename test fixtures by topic (`test_<topic>_00X.json`)

### Fixed

- Fix existing ECS fields:
  - `process.hash.md5`: map raw field `detail.objectFileHashMd5` in addition to `detail.ObjectFileHashMd5` on process creation events
  - `process.hash.sha1`: map raw field `detail.objectFileHashSha1` in addition to `detail.ObjectFileHashSha1` on process creation events
  - `process.hash.sha256`: map raw field `detail.objectFileHashSha256` in addition to `detail.ObjectFileHashSha256` on process creation events

## [1.0.1] - 2026-11-16

### Added

- Parse new custom fields:
  - `action.properties.ScriptBlockSize`: compute the UTF-8 byte size of `action.properties.ScriptBlockText` from raw field `detail.objectRawDataStr`, keep the largest value when multi-valued and skip empty values

## [1.0.0] - 2026-06-15

### Added

- Parse new ECS fields:
  - `destination.as.organization.name`
  - `destination.domain`
  - `destination.geo.country_name`
  - `destination.ip`
  - `destination.mac`
  - `destination.port`
  - `event.severity`
  - `file.name`
  - `network.application`
  - `observer.name`
  - `source.as.organization.name`
  - `source.geo.city_name`
  - `source.geo.country_name`
  - `source.ip`
  - `source.mac`
  - `source.port`
- Parse new custom fields:
  - `trendmicro.visionone.oat.attackphase.source`
  - `trendmicro.visionone.oat.attackphase.target`
  - `trendmicro.visionone.oat.count`
  - `trendmicro.visionone.oat.filter.id`
  - `trendmicro.visionone.oat.malName`
  - `trendmicro.visionone.oat.malType`
  - `trendmicro.visionone.oat.riskLevel` (extended fallback mapping)
  - `trendmicro.visionone.oat.threatType`

### Changed

- Extend the parsing of existing ECS fields:
  - `event.provider`
  - `host.name`
  - `observer.product`
  - `process.executable`
  - `rule.name`
  - `threat.tactic.id`
  - `url.original`
  - `user.domain`
  - `user.name`
- EXtend the parsing of existing custom fields:
  - `trendmicro.visionone.oat.riskLevel`

### Fixed

- Anonymize JSON test files
  - IP addresses
  - domains
  - hostnames
  - usernames
- Cast some fields with the right type to match the ECS reference
