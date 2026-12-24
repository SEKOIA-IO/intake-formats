# VirtualMetric

## Description

VirtualMetric DataStream collects security and operations logs from many sources, normalizes them and routes them to SIEM, data lake and storage destinations.

## Intakes

- **VirtualMetric DataStream**: the events that DataStream sends to Sekoia over HTTPS, each one a JSON object in the Elastic Common Schema (ECS).

DataStream normalizes security events through Microsoft ASIM before it converts them to ECS. Those events carry `event.schema_version`. ASIM keeps some things in other fields than ECS does, so the format maps those events field by field. For example, a new process moves from `target.process` to `process`, and the account that logged on, that a process runs as or that was created moves from `destination.user` to `user.target`. Every other event is ECS already, and the format copies its field sets. The exceptions are `client`, `server`, `log` and `related`. When an event names its hosts only as client and server, they go to `source` and `destination`. From `log`, the format takes the file path, the level, the logger and the name of the syslog host. Sekoia fills in `related` itself.

Windows events that the DataStream agent reads keep their own fields under `winlog.event_data`. The format keeps those fields in `action.properties` and maps the accounts, the source address, the process and the service to ECS, as Sekoia's Windows formats do. It also sets the category and type of the common Security, System and Sysmon events.

Older DataStream routes send some ASIM values under ECS names, such as `network.protocol: TCP` or `event.type: Logon`. The format turns those into ECS values too.

The format declares one custom field, `action.properties`, for the fields of a Windows event. Every other field it sets is in Sekoia's taxonomy. The whole event stays in `message`, including the fields the taxonomy does not define.
