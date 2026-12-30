# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.1.0] - 2026-12-30

### Added

- Support 144 new messages:
  - access: 106017, 106103, 113042, 201008, 201010, 313009, 322004, 401004 and 418001
  - authentication and users: 109100, 109207, 109210, 113008, 113009, 113014 to 113016, 113022, 113023, 113028, 113034, 308001, 315011, 324303, 502103, 605005, 606001 to 606004, 611102, 746012, 746013 and 746016
  - configuration: 111001 and 111004
  - connections, NAT and routing: 110006, 110007, 303002, 305009, 305010, 314001, 317077, 317078, 507002, 602101, 607002 and 805001
  - IPsec: 602305, 713048, 713255, 713257, 713259, 713903, 713904, 750001, 750002, 750007, 750014, 751002, 751022, 752003, 752011, 752012, 752015 and 752016
  - certificates and SSL: 717009, 717022, 717025, 717027 to 717030, 717054, 717055, 717058, 725004, 725005, 725008, 725010 to 725012, 725014, 725016, 725017, 725021, 725022, 725024 and 725026
  - system: 199015 to 199018, 199025, 302010, 414003, 414007, 444303, 444306, 604103, 711004, 735010, 735013, 735014 and 771002
  - intrusion detection: 400011, 400014 and 400015
  - VPN sessions: 403503, 603108, 603109, 716002, 716615, 716616, 721016, 721018, 722003, 722010, 722029 to 722031, 722035, 722036, 722041, 722055, 734001, 734003, 737001, 737003, 737006, 737010, 737014, 737026, 737029, 737031, 737033 to 737035, 737038, 737200, 737201, 737400, 737401 and 737404
- Support events whose Cisco header is in the syslog app name (`log.syslog.appname`) instead of the message
- Support headers with a message class, even empty (e.g., `%FTD-session-6-302014`, `%FTD--4-733100`)
- Add smart descriptions for sessions, `sudo` commands, privilege changes, intrusion signatures, file transfers, routes, DHCP leases and connections between named hosts
- Add fixtures for the new messages and for new variants of messages 106023, 106100, 110002, 111007, 113004, 113019, 113039, 302013 to 302016, 313005, 402119, 430002, 602303, 602304, 609001, 710006, 722051, 725001 and 733100
- Parse new ECS fields:
  - `client.ip`: map from the address granted in message 604103
  - `client.mac`: map from the client identifier of message 604103
  - `event.duration`: map from raw field `ConnectionDuration`, converted to nanoseconds
  - `event.start`: map from raw field `FirstPacketSecond`
  - `observer.egress.zone`: map from raw field `EgressZone`
  - `observer.ingress.zone`: map from raw field `IngressZone`
  - `process.working_directory`: map from the `PWD` value of `sudo` commands in message 199017
  - `rule.id`: map from the signature ID of messages 400011, 400014 and 400015
  - `tls.cipher`: map from the cipher chosen in message 725012
  - `tls.server.x509.issuer.distinguished_name`: map from the `Issuer Name` value of messages 717054 and 717055
  - `tls.server.x509.serial_number`: map from the `Serial Number` value of messages 717054 and 717055
  - `tls.server.x509.subject.distinguished_name`: map from the `Subject Name` value of messages 717054 and 717055
  - `user.target.name`: map from the `USER` value of `sudo` commands in message 199017
- Parse new custom fields:
  - `cisco.ftd.egress_vrf`: map from raw field `EgressVRF`
  - `cisco.ftd.ingress_vrf`: map from raw field `IngressVRF`
  - `cisco.ftd.nap_policy`: map from raw field `NAPPolicy`
  - `cisco.ftd.prefilter_policy`: map from raw field `Prefilter Policy`
  - `cisco.ftd.referenced_host`: map from raw field `ReferencedHost`
  - `cisco.privilege_level.new`: map from the `To` value of message 502103
  - `cisco.privilege_level.old`: map from the `From` value of message 502103

### Changed

- Extend parsing of existing ECS fields:
  - `action.name`: map from the action of the new messages
  - `destination.bytes`: map from the `Out` bytes of message 722031
  - `destination.domain`: map from the destination or peer when it is a host name in messages 106023, 106100, 106103, 113022, 113023, 302013 to 302016, 313005, 602303 to 602305, 725005, 725017, 725024 and in the new IKEv2 messages
  - `destination.ip`: map from the destination, server or peer address of the new messages
  - `destination.nat.ip`: map from raw field `NAT_ResponderIP`, and from messages 313009 and 805001
  - `destination.nat.port`: map from raw field `NAT_ResponderPort`, and from messages 313009 and 805001
  - `destination.packets`: map from the `Out` packets of message 722031
  - `destination.port`: map from the destination port of the new messages and of message 110003
  - `dns.question.name`: map from the host name of message 746016
  - `event.category`: set according to the topic of the new messages (`authentication`, `configuration`, `host`, `iam`, `intrusion_detection`, `network`, `process` or `session`)
  - `event.outcome`: set to `success` for messages 113008, 605005 and 752016, and to `failure` for messages 113015, 113016, 308001, 602305, 611102, 713257, 717009, 717027, 750003, 751022, 752012 and 752015
  - `event.reason`: map from the text of the new messages
  - `event.type`: set according to the new messages
  - `file.name`: map from the file of message 303002
  - `network.application`: map from the service of message 605005
  - `network.protocol`: map from messages 303002, 314001 and 607002
  - `network.transport`: map from the protocol of the new messages
  - `observer.egress.interface.name`: map from raw field `EgressInterface`, and from the new messages and message 110003
  - `observer.ingress.interface.name`: map from raw field `IngressInterface`, and from the new messages and message 110003
  - `process.command_line`: map from the `COMMAND` value of `sudo` commands in message 199017
  - `process.name`: map from messages 199015 to 199018 and 711004
  - `process.pid`: map from messages 199015 to 199018
  - `rule.name`: map from the signature of messages 400011, 400014 and 400015, from the DAP records of message 734001 and from the group policy of messages 113009 and 722041
  - `source.bytes`: map from the `In` bytes of message 722030
  - `source.domain`: map from the source or peer when it is a host name in messages 106023, 106100, 106103, 302013 to 302016, 313005, 402119, 602303 to 602305, 609001, 609002 and in the new IKEv2 messages
  - `source.ip`: map from the source, client or user address of the new messages
  - `source.nat.ip`: map from raw field `NAT_InitiatorIP`, and from messages 313009 and 805001
  - `source.nat.port`: map from raw field `NAT_InitiatorPort`, and from messages 313009 and 805001
  - `source.packets`: map from the `In` packets of message 722030
  - `source.port`: map from the source port of the new messages and of message 110003
  - `tls.client.x509.serial_number`: map from messages 717009, 717022 and 717029
  - `tls.client.x509.subject.distinguished_name`: map from messages 717009, 717022 and 717029
  - `user.domain`: map from the `Group` value of the new messages, from the destination user of message 313005 and from the email domain of the user in messages 302013 to 302016, 305011 and 305012
  - `user.name`: map from the user of the new messages and from the destination user of message 313005
- Extend parsing of existing custom fields:
  - `cisco.client_type`: map from message 722055
  - `cisco.ftd.event.duration`: map from message 711004
  - `cisco.ftd.icmp_code`: map from raw field `ICMPCode`, and from messages 313009 and 418001
  - `cisco.ftd.icmp_type`: map from raw field `ICMPType`, and from messages 313009 and 418001
  - `cisco.process.call_stack`: map from message 711004
  - `cisco.process.instruction_pointer`: map from message 711004

### Fixed

- Support any username (e.g., an email address or a certificate DN) in messages 113019, 113039, 716058, 716059, 722028, 722032 to 722034, 722037 and 722051
- Support messages 402119, 602303, 602304 and 725001 with or without a final period, message 710006 without ports, message 110003 with any port, message 111007 from the console and message 113004 for accounting
- Fix existing ECS fields:
  - `@timestamp`: map from the header date when it includes the year
  - `action.name`: map from the action of message 725003 instead of `ssl`, exclude the session ID and the pool name in message 737016, and exclude the leading space in message 733100
  - `destination.ip`: swap with the source for outbound connections in messages 302013, 302015 and 302020
  - `destination.nat.ip`: swap with the source for outbound connections in messages 302013 and 302015
  - `destination.nat.port`: swap with the source for outbound connections in messages 302013 and 302015
  - `destination.port`: swap with the source for outbound connections in messages 302013, 302015 and 302020
  - `event.type`: remove `error` for message 750003, not allowed by ECS with the `network` category
  - `host.hostname`: exclude the header date
  - `host.ip`: map from the header address when it follows a date
  - `host.name`: exclude the header date, and stop setting it from the email domain of the user in messages 302013 to 302016, 305011 and 305012
  - `observer.egress.interface.name`: swap with the ingress interface for outbound connections in messages 302013 and 302015
  - `observer.ingress.interface.name`: swap with the egress interface for outbound connections in messages 302013 and 302015
  - `source.ip`: swap with the destination for outbound connections in messages 302013, 302015 and 302020, and map from the client address instead of the assigned address for message 722051 with the header in the app name
  - `source.nat.ip`: swap with the destination for outbound connections in messages 302013 and 302015, and stop setting it from the client address of message 722051 with the header in the app name
  - `source.nat.port`: swap with the destination for outbound connections in messages 302013 and 302015
  - `source.port`: swap with the destination for outbound connections in messages 302013, 302015 and 302020
  - `user.name`: exclude the email domain in messages 302013 to 302016, and ignore `Unknown` in messages 750003 and 750006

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
