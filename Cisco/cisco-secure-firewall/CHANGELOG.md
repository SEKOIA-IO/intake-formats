# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.20] - 2026-12-30

### Added

- Add fixtures for messages 106021, 110002, 302013 to 302016, 302020, 313001, 419002, 609001, 710003, 710005, 722022, 725002, 725007 and 750006

### Changed

- Rename test fixtures by topic (`test_<topic>_00X.json`)

### Removed

- Remove redundant test fixtures

### Fixed

- Fix existing ECS fields:
  - `http.request.method`: map the HTTP method of ASA message 111007 (e.g., `POST`)

## [1.0.19] - 2026-02-11

### Added

- Add smart descriptions for executed commands
- Parse new ECS fields:
  - `process.command_line`: map from the command of messages 111008, 111009 and 111010

### Changed

- Extend parsing of existing ECS fields:
  - `source.ip`: map from the client address of message 111010
  - `user.name`: map from the user of messages 111009 and 111010

### Fixed

- Fix existing ECS fields:
  - `action.name`: stop mapping the command of message 111008, now mapped to `process.command_line`
  - `event.action`: map the full text following the process ID in message 199019
  - `host.name`: stop mapping the first word following the process ID in message 199019, which is not a host name
  - `user.name`: map the user attached to the `faddr` address in messages 302020 and 302021

## [1.0.18] - 2025-12-19

### Fixed

- Fix existing ECS fields:
  - `action.name`: support the trailing period of message 111008
  - `user.name`: support the trailing period of message 111008

## [1.0.17] - 2025-07-03

### Added

- Add smart descriptions for failed authentications

### Changed

- Ignore masked values (`*****`)
- Extend parsing of existing ECS fields:
  - `destination.ip`: map from the authentication server of message 113005
  - `event.category`: set to `authentication` for messages 113005 and 716039
  - `event.outcome`: set to `failure` for messages 113005 and 716039
  - `event.type`: set to `start` for messages 113005 and 716039
  - `source.ip`: map from the user address of messages 113005 and 716039
  - `user.domain`: map from the `Group` value of message 716039
  - `user.name`: map from the user of messages 113005 and 716039

## [1.0.16] - 2025-05-28

### Changed

- Extend parsing of existing ECS fields:
  - `action.name`: map from the WebVPN session creation variant of message 722051
  - `source.ip`: map from the WebVPN session creation variant of message 722051
  - `user.name`: map from the WebVPN session creation variant of message 722051

## [1.0.15] - 2025-04-08

### Fixed

- Fix existing ECS fields:
  - `user.name`: support special characters (e.g., `.`) in the username of message 113039

## [1.0.14] - 2025-03-25

### Changed

- Extend parsing of existing ECS fields:
  - `destination.domain`: map from the `Remote` value of message 750006 when it is a host name
  - `destination.ip`: map from the `Remote` value of message 750006
  - `destination.port`: map from the `Remote` value of message 750006
  - `event.reason`: map from the text of message 750006
  - `source.domain`: map from the `Local` value of message 750006 when it is a host name
  - `source.ip`: map from the `Local` value of message 750006
  - `source.port`: map from the `Local` value of message 750006
  - `user.name`: map from the `Username` value of message 750006

## [1.0.13] - 2025-02-12

### Changed

- Extend parsing of existing ECS fields:
  - `source.ip`: map from the `IP` value of message 722051
  - `user.domain`: map from the `Group` value of message 722051
  - `user.name`: map from the `User` value of message 722051

## [1.0.12] - 2025-02-03

### Added

- Parse new ECS fields:
  - `destination.domain`: map from the `Remote` value of message 750003 when it is a host name
  - `source.domain`: map from the `Local` value of message 750003 when it is a host name

### Fixed

- Fix existing ECS fields:
  - `user.name`: support any username format in message 750003 (e.g., an IP address)
- Fix existing custom fields:
  - `cisco.process.call_stack`: correct the condition that skips messages without a call stack

## [1.0.11] - 2025-01-30

### Added

- Parse new ECS fields:
  - `observer.egress.interface.name`: map from the destination interface
  - `observer.ingress.interface.name`: map from the source interface

### Changed

- Extend parsing of existing ECS fields:
  - `host.name`: map from the domain following `@` in the user of messages 302013 to 302016, 305011 and 305012
  - `user.name`: map from the user of messages 302013 to 302016

### Fixed

- Fix existing custom fields:
  - `cisco.process.call_stack`: skip messages without a call stack

## [1.0.10] - 2025-01-24

### Added

- Add smart descriptions for more message types

### Changed

- Extend parsing of existing ECS fields:
  - `action.name`: map from the text of message 852001

## [1.0.9] - 2025-01-20

### Changed

- Support headers without a colon after the message number
- Extend parsing of existing ECS fields:
  - `destination.ip`: map from the `Remote` value of message 750003
  - `destination.port`: map from the `Remote` value of message 750003
  - `event.action`: set to `connection-error` for message 750003
  - `event.reason`: map from the error of message 750003
  - `event.type`: set to `connection` and `error` for message 750003
  - `source.ip`: map from the `Local` value of message 750003
  - `source.port`: map from the `Local` value of message 750003
  - `user.name`: map from the `Username` value of message 750003

## [1.0.8] - 2024-12-17

### Changed

- Support the authorization variant of message 113004
- Extend parsing of existing ECS fields:
  - `event.category`: set to `iam` for message 109201 and to `session` for messages 113019 and 113039
  - `event.reason`: map from the text of messages 109201, 113019 and 113039
  - `event.type`: set to `user` for message 109201, to `end` for message 113019 and to `start` for message 113039
  - `source.ip`: map from the `Assigned IP` value of message 109201 and from the `IP` value of messages 113019 and 113039
  - `user.domain`: map from the `Group` value of messages 113019 and 113039
  - `user.name`: map from the user of messages 109201, 113019 and 113039

## [1.0.7] - 2024-09-20

### Added

- Add smart descriptions for user login, logout and authentication messages

### Changed

- Extend parsing of existing ECS fields:
  - `action.name`: map from the command of message 111008 and from the text of messages 611101 and 611103
  - `event.category`: set to `authentication` for messages 113012, 611101 and 611103
  - `event.outcome`: set to `success` for messages 113012, 611101 and 611103
  - `event.type`: set to `start` for message 113012, to `info` for message 611101 and to `end` for message 611103
  - `source.ip`: map from the user address of message 611101
  - `user.name`: map from the user of messages 111008, 113012, 611101 and 611103

## [1.0.6] - 2024-07-15

### Fixed

- Fix existing ECS fields:
  - `destination.ip`: map from the `laddr` address of messages 302020 and 302021, instead of the `faddr` address
  - `destination.port`: map from the `laddr` port of messages 302020 and 302021, instead of the `faddr` port
  - `source.ip`: map from the `faddr` address of messages 302020 and 302021, instead of the `laddr` address
  - `source.port`: map from the `faddr` port of messages 302020 and 302021

## [1.0.5] - 2024-04-08

### Removed

- Remove existing ECS fields:
  - `event.kind`: stop setting the default value `event`

## [1.0.4] - 2024-03-28

### Added

- Add a smart description for user authentication messages
- Parse new ECS fields:
  - `event.outcome`: set to `success` for message 113004

### Changed

- Extend parsing of existing ECS fields:
  - `destination.ip`: map from the authentication server of message 113004
  - `event.category`: set to `authentication` for message 113004
  - `event.type`: set to `start` for message 113004
  - `user.name`: map from the user of message 113004

## [1.0.3] - 2024-03-11

### Fixed

- Support a leading space in messages without a syslog header

## [1.0.2] - 2023-11-02

### Added

- Add a smart description for connection events

## [1.0.1] - 2023-10-31

### Added

- Add smart descriptions for the newly parsed messages
- Parse new ECS fields:
  - `tls.client.x509.issuer.distinguished_name`: map from the peer certificate of tunnel group search messages
  - `tls.client.x509.serial_number`: map from the peer certificate of tunnel group search messages
  - `tls.client.x509.subject.distinguished_name`: map from the peer certificate of tunnel group search messages
- Parse new custom fields:
  - `cisco.ac.rule_action`: map from the `AccessControlRuleAction` field
  - `cisco.client_type`: map from the `Client Type` value of VPN session messages
  - `cisco.device_id`: map from the `DeviceUUID` field
  - `cisco.process.call_stack`: map from the `Call stack` value of CPU hog messages
  - `cisco.process.instruction_pointer`: map from the `PC` value of CPU hog messages
  - `cisco.url_category`: map from the `URLCategory` field
  - `cisco.web_application`: map from the `WebApplication` field

### Changed

- Extend parsing of existing ECS fields:
  - `event.reason`: map from the message text of VPN session, tunnel group search and CPU hog messages
  - `process.name`: map from the `Process` value of CPU hog messages
  - `rule.name`: map from the `GroupPolicy` value of VPN session messages
  - `source.nat.ip`: map from the `IP` value of VPN address assignment messages

### Fixed

- Fix existing ECS fields:
  - `host.name`: stop mapping the `PC` value of CPU hog messages, which is an instruction pointer
  - `source.ip`: map the IPv4 or IPv6 address assigned to the session in VPN address assignment messages, instead of the `IP` value

## [1.0.0] - 2023-09-14

### Added

- Add the initial parser for ASA, FTD and NGIPS messages
- Add smart descriptions
- Parse VPN session, tunnel group search and CPU hog messages received without a product code
