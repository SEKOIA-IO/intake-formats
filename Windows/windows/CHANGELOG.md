# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.1.1] - 2026-12-29

### Fixed

- Fix existing ECS fields:
  - `dll.pe.imphash`: leave out hashes made only of zeros, sent when the hash is unknown
  - `file.hash.sha384`: leave out hashes made only of zeros, sent when the hash is unknown
  - `file.hash.sha512`: leave out hashes made only of zeros, sent when the hash is unknown
  - `file.pe.imphash`: leave out hashes made only of zeros, sent when the hash is unknown
  - `process.pe.imphash`: leave out hashes made only of zeros, sent when the hash is unknown
  - `related.hash`: leave out hashes made only of zeros, sent when the hash is unknown
- Fix existing custom fields:
  - `dll.hash.imphash`: leave out hashes made only of zeros, sent when the hash is unknown

## [1.1.0] - 2026-12-17

### Added

- Parse new ECS fields:
  - `dll.code_signature.exists`: map from raw field `Signed` for Sysmon image load events (7)
  - `dll.code_signature.status`: map from raw field `SignatureStatus` for Sysmon image load events (7)
  - `dll.code_signature.subject_name`: map from raw field `Signature` for Sysmon image load events (7)
  - `dll.code_signature.valid`: map from raw field `SignatureStatus` (`Valid`) for Sysmon image load events (7)
  - `dll.pe.company`: map from raw field `Company` for Sysmon image load events (7)
  - `dll.pe.description`: map from raw field `Description` for Sysmon image load events (7)
  - `dll.pe.file_version`: map from raw field `FileVersion` for Sysmon image load events (7)
  - `dll.pe.original_file_name`: map from raw field `OriginalFileName` for Sysmon image load events (7)
  - `dll.pe.product`: map from raw field `Product` for Sysmon image load events (7)
  - `dns.id`: map from raw field `TransactionID` for DNS Server debug logs collected by NXLog
  - `dns.op_code`: map from the opcode letter of DNS Server debug log packet lines, normalized to the ECS values `QUERY`, `NOTIFY` and `UPDATE`
  - `dns.question.type`: map from raw field `QueryType` for DNS Server debug logs collected by NXLog
  - `error.code`: map from raw fields `SubStatus`/`Status` for failed logon events (4625) and from raw field `Status` for Kerberos and credential validation events (4768, 4769, 4771, 4776)
  - `error.message`: map from raw field `Description` for Sysmon error events (255)
  - `event.action`: map from raw field `EventType` for NXLog file integrity events (im_fim)
  - `event.severity`: map from raw field `Severity ID` for Windows Defender events
  - `file.code_signature.exists`: map from raw field `Signed` for Sysmon driver load events (6)
  - `file.code_signature.status`: map from raw field `SignatureStatus` for Sysmon driver load events (6)
  - `file.code_signature.subject_name`: map from raw field `Signature` for Sysmon driver load events (6)
  - `file.code_signature.valid`: map from raw field `SignatureStatus` (`Valid`) for Sysmon driver load events (6)
  - `file.directory`: map from share access paths (5140, 5145), Windows Defender raw fields `Path` and `Threat resource path`, PowerShell script block raw field `Path` (4104), raw field `KeyFilePath` for key file operation events (5058) and raw field `FileName` for NXLog file integrity events (im_fim)
  - `file.hash.sha1`: map from raw field `Digest` for NXLog file integrity events (im_fim), and from raw field `Hashes` for Sysmon driver load events (6), Sysmon file events (15, 23, 24, 26, 28) and Windows Defender events (1120)
  - `file.hash.sha384`: map from raw field `Digest` for NXLog file integrity events (im_fim)
  - `file.hash.sha512`: map from raw field `Digest` for NXLog file integrity events (im_fim)
  - `file.mtime`: map from raw field `ModificationTime` for NXLog file integrity events (im_fim)
  - `file.type`: map from raw field `Object` for NXLog file integrity events (im_fim)
  - `group.domain`: map from raw field `TargetDomainName` for group management events
  - `group.id`: map from raw field `TargetSid` for group management events
  - `group.name`: map from raw field `TargetUserName` for group management events
  - `host.ip`: map from raw field `MessageSourceAddress` when it is a valid IP address
  - `network.direction`: map from raw field `Initiated` for Sysmon network connection events (3), raw field `Direction` for Windows Filtering Platform events and raw field `Direction` (`Rcv`/`Snd`) for DNS Server debug logs
  - `network.iana_number`: map from numeric raw field `Protocol`
  - `process.entity_id`: map from raw fields `ProcessGuid` and `SourceProcessGuid`
  - `process.exit_code`: map from raw field `Status` for process termination events (4689)
  - `process.parent.entity_id`: map from raw field `ParentProcessGuid`
  - `process.parent.user.name`: map from raw field `ParentUser`
  - `process.pe.company`: map from raw field `Company` for Sysmon process creation events (1)
  - `process.pe.description`: map from raw field `Description` for Sysmon process creation events (1)
  - `process.pe.file_version`: map from raw field `FileVersion` for Sysmon process creation events (1)
  - `process.pe.original_file_name`: map from raw field `OriginalFileName` for Sysmon process creation events (1)
  - `process.pe.product`: map from raw field `Product` for Sysmon process creation events (1)
  - `process.user.name`: map from raw field `User` for Sysmon events
  - `service.name`: map from raw field `ServiceName` for service installation events (4697, 7045)
  - `user.changes.full_name`: map from raw field `DisplayName` for user account change events (4738)
  - `user.changes.name`: map from raw field `SamAccountName` for user account change events (4738)
  - `user.target.full_name`: map from raw field `DisplayName` for account creation and change events (4720, 4741, 4742)
  - `user.target.group.domain`: map from raw field `TargetDomainName` for group membership events
  - `user.target.group.id`: map from raw field `TargetSid` for group membership events
  - `user.target.group.name`: map from raw field `TargetUserName` for group membership events
- Parse new custom fields:
  - `action.properties.Archived`: map from raw field `Archived` for Sysmon file delete events (23)
  - `action.properties.DnsOpcode`: map from the raw opcode letter of DNS Server debug log packet lines
  - `action.properties.FilterOrigin`: map from raw field `FilterOrigin` for Windows Filtering Platform events (e.g. 5157)
  - `action.properties.FilterRTID`: map from raw field `FilterRTID` for Windows Filtering Platform events (e.g. 5154, 5156, 5157)
  - `action.properties.IsExecutable`: map from raw field `IsExecutable` for Sysmon file delete events (23, 26)
  - `action.properties.LayerName`: map from raw field `LayerName` for Windows Filtering Platform events (e.g. 5154, 5156, 5157)
  - `action.properties.LayerRTID`: map from raw field `LayerRTID` for Windows Filtering Platform events (e.g. 5154, 5156, 5157)
  - `action.properties.LoggingProcessId`: map from the collector header raw field `ProcessID` for records that are not Windows event-log records (e.g. NXLog internal events)
  - `action.properties.LoggingThreadId`: map from the collector header raw field `ThreadID` for records that are not Windows event-log records (e.g. DNS Server debug logs)
  - `action.properties.LogonGuid`: map from raw field `LogonGuid` for every event carrying it (e.g. 4624, 4648, 4769, Sysmon 1)
  - `action.properties.PackageName`: map from raw field `PackageName` for credential validation events (4776)
  - `action.properties.PreviousCreationUtcTime`: map from raw field `PreviousCreationUtcTime` for Sysmon file creation time change events (2)
  - `action.properties.PrimaryGroupId`: map from raw field `PrimaryGroupId` for every event carrying it (e.g. 4720, 4738), unset when the raw value is empty or `-`
  - `action.properties.SecuritySettings`: map from raw field `SecuritySettings` for every event carrying it (e.g. 4882), keeping newlines, tabs and backslashes
  - `action.properties.ServerName`: map from raw field `ServerName` for Failover Clustering events (5159)
  - `action.properties.TargetLogonGuid`: map from raw field `TargetLogonGuid` for explicit credential logon events (4648)
  - `action.properties.TargetService`: map from raw field `TargetService` for NTLM events (4020)
- Add test fixtures covering event IDs 2, 5, 10, 12, 23, 56, 129, 140, 200, 213, 403, 600, 1001, 1033, 1040, 1102, 1704, 2623, 4017, 4020, 4648, 4672, 4674, 4688, 4689, 4699, 4722, 4724, 4725, 4732, 4733, 4738, 4740, 4756, 4771, 4776, 4799, 4882, 4985, 5058, 5061, 5140, 5157, 5159, 5379, 5719, 6000, 6013, 7031, 7036, 7040, 10016, 40961, 45058, NXLog file integrity and internal events, and DNS Server debug logs

### Changed

- Extend parsing of existing ECS fields:
  - `destination.ip`: map from raw field `TargetIP` for NTLM events
  - `dns.response_code`: map from raw field `ResponseCode` for DNS Server debug logs collected by NXLog
  - `event.category`: set to `file` for NXLog file integrity events (im_fim) carrying raw field `EventType`
  - `event.provider`: fall back on raw field `Provider` when raw field `SourceName` is missing
  - `event.reason`: map from raw field `Reason` for NPS events
  - `event.type`: map from raw field `EventType` (`ADD` -> `creation`, `CHANGE`/`RENAME` -> `change`, `DELETE` -> `deletion`) for NXLog file integrity events (im_fim)
  - `file.hash.md5`: map from raw field `Digest` for NXLog file integrity events (im_fim), and from raw field `Hashes` for Sysmon driver load events (6) and Windows Defender events (1120)
  - `file.hash.sha256`: map from raw field `Digest` for NXLog file integrity events (im_fim), and from raw field `Hashes` for Sysmon driver load events (6) and Windows Defender events (1120)
  - `file.name`: map from raw field `PipeName` for Sysmon pipe events (17, 18), as in Beats/winlogbeat, and from the same sources as `file.path`
  - `file.path`: map from Sysmon driver load events (6), share access paths (5140, 5145), Windows Defender raw fields `Path` and `Threat resource path`, PowerShell script block raw field `Path` (4104), raw field `KeyFilePath` for key file operation events (5058), NXLog file integrity events (im_fim), and raw field `ObjectName` for every event whose `ObjectType` is `File` or `Process`
  - `file.pe.imphash`: map from raw field `Hashes` for Sysmon driver load events (6)
  - `file.size`: map from raw field `FileSize` for NXLog file integrity events (im_fim)
  - `process.executable`: map from raw fields `NewProcessName` and `SourceImage` for every event carrying them, from raw field `Application` for Windows Filtering Platform events, from raw field `Process Name` for Windows Defender events and from raw field `CallerProcessName` for group and local group enumeration events (4798, 4799)
  - `process.parent.pid`: map from raw fields `Creator Process ID` and `ParentProcessId` for every event carrying them (including scheduled task events 4698-4702), and from raw field `ProcessId` for process creation events (4688), ignoring zero ids
  - `process.pid`: map from raw fields `ProcessId` (except 4688), `NewProcessId`, `CallerProcessId` (4798, 4799), `ClientProcessId` (4698-4702, 5058, 5379), `Process ID` in raw field `Message`, `ID de processus` in raw field `Message` for French Windows Filtering Platform events (e.g. 5157), and Sysmon raw fields `ProcessId`/`SourceProcessId` (top-level raw field first, then raw field `Message`), ignoring zero ids
  - `process.thread.id`: map from raw field `SourceThreadId` for Sysmon process access events (10)
  - `registry.hive`: map from raw field `ObjectName` for every event whose `ObjectType` is `Key`
  - `registry.key`: map from raw field `ObjectName` for every event whose `ObjectType` is `Key`
  - `registry.path`: map from raw field `ObjectName` for every event whose `ObjectType` is `Key`, and from raw field `ObjectValueName` for registry value change events (4657)
  - `registry.value`: map from raw field `ObjectValueName` for registry value change events (4657)
  - `rule.name`: map from raw field `NetworkPolicyName` for NPS events
  - `source.domain`: map from raw fields `WorkstationName` and `Workstation` (e.g. 4776), and from raw field `TargetDomainName` (caller computer name) for account lockout events (4740)
  - `source.ip`: map from `Client IP:`/`IP du client :` in raw field `Message` for every event carrying it, from raw field `Workstation` when it is an IP address, and from raw field `TargetDomainName` (caller computer address) for account lockout events (4740)
  - `source.port`: map from raw field `IpPort`
  - `url.original`: map from `Requested URI:`/`URI demandé :` in raw field `Message` for AD FS Auditing events (e.g. 1102)
  - `user.domain`: map from raw field `param6` for DCOM events (10016) and from raw field `UserName` for TaskScheduler events
  - `user.id`: map from raw field `param8` for DCOM events (10016)
  - `user.name`: map from raw field `param7` for DCOM events (10016) and from raw field `UserName` for TaskScheduler events
  - `user.target.id`: map from raw field `TargetSid` for every user/computer account event and from raw field `MemberSid` for group membership events
  - `user.target.name`: map from raw field `MemberName` for every group membership event
- Extend parsing of existing custom fields:
  - `action.properties.Content`: map from Sysmon raw field `Contents` for every event carrying it instead of a fixed event ID list
  - `action.properties.HostApplication`: map from raw field `ContextInfo` for every event carrying it as a string instead of a fixed event ID list (e.g. 4100)
  - `action.properties.HostName`: map from raw field `ContextInfo` for every event carrying it as a string instead of a fixed event ID list (e.g. 4100)
  - `action.properties.HostUrl`: map from Sysmon raw field `Contents` for every event carrying it instead of a fixed event ID list
  - `action.properties.OperationType`: map from raw field `Message` for every directory service change event carrying an `Operation:` section instead of 5136 only
  - `action.properties.ReasonCode`: map from raw field `ReasonCode` for every NPS event instead of 6274 only
  - `action.properties.ReferrerUrl`: map from Sysmon raw field `Contents` for every event carrying it instead of a fixed event ID list
  - `action.properties.TaskContent`: map from raw fields `TaskContent`/`TaskContentNew` for every scheduled task event (e.g. 4702) instead of 4698 only
  - `action.properties.TaskContentNew_Args`: map from raw fields `TaskContent`/`TaskContentNew` for every scheduled task event (e.g. 4702) instead of 4698 only
  - `action.properties.TaskContentNew_Command`: map from raw fields `TaskContent`/`TaskContentNew` for every scheduled task event (e.g. 4702) instead of 4698 only
  - `action.properties.ZoneId`: map from Sysmon raw field `Contents` for every event carrying it instead of a fixed event ID list
- Document the custom fields declared in the format schema (descriptions completed from the Windows and ECS documentation) and declare `action.properties.FailureCode` as keyword instead of integer, since it holds hexadecimal codes such as `0x0`

### Fixed

- Fix existing ECS fields:
  - `action.id`: map from raw field `EventID` sent as an object (`content`, `Qualifiers`) by XML-rendered collectors (previously a `Cannot set field 'action.id'` warning)
  - `action.name`: stop naming AD FS Auditing events after the Security events sharing their event ID (e.g. AD FS 1102 named `The audit log was cleared`)
  - `action.record_id`: map from raw field `EventRecordID` for XML-rendered collectors
  - `destination.address`: map from raw field `DestAddress` when given as `ip:port` (e.g. FailoverClustering 5159), instead of producing a warning
  - `destination.ip`: map from raw field `DestAddress` when given as `ip:port` (e.g. FailoverClustering 5159), instead of producing a warning
  - `destination.port`: map from raw field `DestAddress` when given as `ip:port` (e.g. FailoverClustering 5159), instead of producing a warning
  - `event.code`: map from raw field `EventID` sent as an object (`content`, `Qualifiers`) by XML-rendered collectors, so that every event ID filter applies
  - `event.reason`: stop filling it with the Sysmon raw field `Description` (PE file description, already in `process.pe.description`/`dll.pe.description`), now mapped to `error.message` for Sysmon error events (255)
  - `host.hostname`: map from raw field `Computer` for XML-rendered collectors
  - `host.name`: map from raw field `Computer` for XML-rendered collectors
  - `log.hostname`: map from raw field `Computer` for XML-rendered collectors
  - `network.transport`: translate numeric IANA protocol numbers (1 -> `icmp`, 6 -> `tcp`, 17 -> `udp`, 58 -> `ipv6-icmp`) instead of keeping the raw number, and lowercase textual protocol names
  - `process.executable`: map from raw field `NewProcessName` for process creation events (4688) carrying raw field `Provider` instead of `SourceName`; map bare process names without a path (e.g. `System`) to `process.name` only; stop mapping the driver of Sysmon driver load events (6)
  - `process.hash.*`: stop mapping the scanned file hashes of Windows Defender events (1120), the driver hashes of Sysmon driver load events (6) and the blocked file hashes of Sysmon file block shredding events (28), now in `file.hash.*`
  - `process.name`: derive from `process.executable` for process creation events (4688) carrying raw field `Provider` instead of `SourceName`; stop mapping the driver of Sysmon driver load events (6)
  - `process.parent.working_directory`: stop deriving `\` from bare process names without a path
  - `process.pe.imphash`: stop mapping the driver import hash of Sysmon driver load events (6), now in `file.pe.imphash`
  - `process.pid`: map from the event's own process id instead of the NXLog header raw field `ProcessID` (the process that wrote the log, e.g. `lsass`/`System`) when the event data identifies a process, and stop mapping it for Windows Defender detection events (1116, 1117) whose `process.*` describes the affected process (raw field `Process Name`)
  - `process.thread.id`: stop mapping from the NXLog header raw field `ThreadID` when `process.pid` comes from the event data or for Windows Defender detection events (1116, 1117) whose `process.*` describes the affected process, and skip non-decimal `ThreadID` values instead of producing a warning
  - `process.working_directory`: stop deriving `\` from bare process names without a path, and stop mapping the driver directory of Sysmon driver load events (6)
  - `source.address`: map from raw field `SourceAddr` for Active Directory replica source events (4929), previously skipped due to a typo; map from raw field `SourceAddress` when given as `ip:port`, instead of producing a warning
  - `source.ip`: map from raw field `SourceAddress` when given as `ip:port`, instead of producing a warning; map from `Client IP:` in raw field `Message` only when the extracted value is an IP address (previously a warning on event 56 from many providers)
  - `source.port`: map from raw field `SourceAddress` when given as `ip:port`, instead of producing a warning
  - `@timestamp`: map from raw field `TimeCreated` when raw field `UtcTime` is missing (XML-rendered collectors)
  - `user.target.domain`: stop mapping the group (raw field `TargetDomainName`) for group membership and group management events, now in `user.target.group.domain`/`group.domain`; stop mapping raw field `TargetDomainName` for account lockout events (4740), where it is the caller computer name, now in `source.domain`/`source.ip`
  - `user.target.name`: stop mapping the group (raw field `TargetUserName`) for group membership and group management events, now in `user.target.group.name`/`group.name`
- Fix existing custom fields:
  - `action.properties.Product`: map from raw field `Product` instead of `FileVersion`
- Skip every `Message`-based stage when raw field `Message` is a JSON object instead of a string (NXLog nested-message configuration, NXLog im_fim/internal events, Directory Synchronization, Entra Connect), previously an invalid event (`AttributeError` in `parsed_message_kv`)

## [1.0.9] - 2026-11-20

### Fixed

- Split `TargetUserName` in UPN format (`user@domain`) into `user.target.name` and `user.target.domain`

## [1.0.8] - 2026-11-16

### Added

- Parse new custom fields:
  - `action.properties.SecurityDescriptor`: map from raw field `SecurityDescriptor` for certificate template events (4898)
  - `action.properties.SessionKeyEncryptionType`: map from raw field `SessionKeyEncryptionType` for Kerberos events (4768, 4769), keeping the hexadecimal value as-is
  - `action.properties.TemplateDSObjectFQDN`: map from raw field `TemplateDSObjectFQDN` for certificate template events (4898)

### Changed

- Extend parsing of existing custom fields:
  - `action.properties.TicketEncryptionType`: document the field and parse it for every Kerberos event carrying it (4768, 4769, 4770)

## [1.0.7] - 2026-11-16

### Added

- Parse new custom fields:
  - `action.properties.ScriptBlockSize`: compute the UTF-8 byte size of `action.properties.ScriptBlockText` from raw field `ScriptBlockText` and skip empty values

## [1.0.6] - 2026-11-06

### Added

- Parse new ECS fields:
  - `source.user.domain`: map from raw field `DomainName`
  - `source.user.name`: map from raw field `Username`
- Parse new custom fields:
  - `action.properties.NtlmVersion`: map from raw field `NtlmVersion`
  - `action.properties.StatusMsg`: map from raw field `StatusMsg`

### Changed

- Extend parsing of existing ECS fields for NTLM Operational events:
  - `source.domain`: identify the remote client machine using raw field `RemoteClientMachine`
  - `source.ip`: populate the remote client address from raw field `ClientIP` when it is a valid IPv4 or IPv6 address
- Extend parsing of existing custom fields:
  - `action.properties.Status`: explicitly preserve the NTLM status code from raw field `Status`, including success values such as `0x0`, without deriving an authentication outcome

### Fixed

- Fix parsing of existing ECS fields for NTLM Operational events:
  - `user.domain`: use raw field `DomainName` when raw field `Username` is present, clearing the inherited system domain when no remote domain is provided
  - `user.name`: use raw field `Username` instead of the logging system account, clearing the inherited system SID to keep the identity consistent

## [1.0.5] - 2026-11-06

### Added

- Parse new ECS fields:
  - `error.code`: map from certificate request denial dispositions (4888) and translated SMB authentication errors (551)
- Parse new custom fields:
  - `action.properties.AccountExpires`
  - `action.properties.AuthenticationLevel`
  - `action.properties.AuthenticationService`
  - `action.properties.CertificateTemplate`
  - `action.properties.ConnectionGUID`
  - `action.properties.DCOMorRPC`
  - `action.properties.LogonHours`
  - `action.properties.RequestClientInfo`
  - `action.properties.RequestId`
  - `action.properties.SPN`
  - `action.properties.SPNValidationPolicy`
  - `action.properties.SessionGUID`
  - `action.properties.SessionId`
  - `action.properties.SubjectAlternativeName`
  - `action.properties.SubjectKeyIdentifier`

### Changed

- Prioritize usable dedicated JSON fields over extraction from `Message`, retaining `Message` as a fallback for historical formats when the corresponding JSON data is unavailable or unusable
- Extend parsing of existing ECS fields:
  - `event.reason`: map from dedicated failure reasons, prioritizing populated `FailureReasonResolved` over `Description` for Security-Auditing event 4625 and retaining historical message fallbacks
  - `process.name`: map from dedicated `RequestClientInfo` before extraction from `Message`
  - `process.pid`: map from decimal or hexadecimal `ProcessId` for Security-Auditing events 4625 and 4663 when `ProcessID` is absent
  - `source.domain`: map from SMB event 551 client names
  - `source.ip`: map from SMB event 551 client data, preferring valid `ClientAddress`, `EventData.ClientAddress`, `ClientName` and `EventData.ClientName` in that order before historical message extraction
  - `source.port`: map from validated IPv4 socket addresses in SMB event 551
  - `user.target.id`: map from `TargetSid` for events 4720 and 4738 when `TargetUserSid` is absent
- Extend parsing of existing custom fields:
  - `action.properties.Accesses`: map from dedicated resolved or readable access lists, retaining historical message fallbacks before unresolved resource codes
  - `action.properties.PasswordLastSet`: map from resolved JSON values when available
  - `action.properties.UserAccountControl`: map from resolved or readable JSON values, retaining the normalized list type and historical message fallbacks, and ignoring empty entries and `"-"` placeholders

### Fixed

- Fix existing ECS fields by no longer populating them with the Windows `"-"` placeholder (raw values in `action.properties` are kept as-is):
  - `dll.name`
  - `event.reason`
  - `process.executable`
  - `process.name`
  - `process.working_directory`
  - `related.user`
  - `rule.name`
  - `user.domain`
  - `user.name`
  - `user.target.domain`
  - `user.target.name`
- Fix existing custom fields:
  - `action.properties.Task`: prefer numeric `TaskValue` over textual `Task`, preventing conversion errors from discarding other event properties

## [1.0.4] - 2026-10-20

### Changed

- Extend parsing of existing custom fields:
  - `action.properties.Path`: map from PowerShell event message payloads when top-level `Path` is absent or empty

## [1.0.3] - 2026-09-30

### Added

- Parse new custom fields:
  - `action.properties.DnsHostName`: map for computer account change events
  - `action.properties.PasswordLastSet`: map for account-management events

## [1.0.2] - 2026-09-10

### Added

- Parse new custom fields:
  - `action.properties.ImpersonationLevel`: map for Windows 4624 events (`An account was successfully logged on`)

## [1.0.1] - 2024-02-29

### Add

- Parse new ECS fields:
  - `registry.path`
