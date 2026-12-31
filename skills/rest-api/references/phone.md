# Zoom Phone API

Endpoint inventory for Zoom Phone, mirroring the official Zoom API Hub OpenAPI document for this product area. This file is the index; the full method/path/summary/operation-ID tables live in the detail files listed at the end, grouped by subject. Open only the group the task needs.

## Canonical Source

- OpenAPI JSON: https://developers.zoom.us/api-hub/phone/methods/endpoints.json
- Base URL: `https://api.zoom.us/v2`
- Authentication details: [authentication.md](authentication.md)

## Notes

- Endpoint methods and paths in the detail files are generated from the official Zoom API Hub `paths` object. If this inventory and the OpenAPI document disagree, the OpenAPI document wins.
- Scope names are defined per operation and frequently use granular scope names. Check the API Hub operation page for the exact scopes before implementation.
- Use this file and its detail files for endpoint discovery and inventory. Use `../examples/` for orchestration patterns, not as the canonical source of path names.
- Nearly every path is under `/phone/`; the one exception is fax upload, `POST /fax/files`.
- Recurring shapes: policies are addressed as `.../policies/{policyType}` (account, user, group, auto receptionist, call queue, shared line group) and settings as `.../settings/{settingType}` (user, site, common area, extension call handling). Phone numbers and members are assigned with `POST .../phone_numbers` / `POST .../members`; where both removal forms exist, `DELETE` on the collection removes all and `DELETE .../{phoneNumberId}` / `.../{memberId}` removes one — some owners (user, common area, Zoom Room, SMS campaign) offer only the single-item form.

## Coverage

354 endpoint operations across 213 path templates and 47 tags.

## Tag Index

| Tag | Operations | Detail file |
|-----|------------:|-------------|
| Accounts | 4 | [phone/numbers-outbound.md](phone/numbers-outbound.md) |
| Alerts | 5 | [phone/safety-emergency.md](phone/safety-emergency.md) |
| Audio Library | 6 | [phone/settings-admin.md](phone/settings-admin.md) |
| Auto Receptionists | 13 | [phone/call-flow.md](phone/call-flow.md) |
| Billing Account | 2 | [phone/numbers-outbound.md](phone/numbers-outbound.md) |
| Blocked List | 5 | [phone/safety-emergency.md](phone/safety-emergency.md) |
| Call Handling | 4 | [phone/settings-admin.md](phone/settings-admin.md) |
| Call Logs | 15 | [phone/logs-media.md](phone/logs-media.md) |
| Call Queues | 17 | [phone/call-flow.md](phone/call-flow.md) |
| Carrier Reseller | 4 | [phone/numbers-outbound.md](phone/numbers-outbound.md) |
| Common Areas | 17 | [phone/users-devices.md](phone/users-devices.md) |
| Dashboard | 11 | [phone/logs-media.md](phone/logs-media.md) |
| Device Line Keys | 2 | [phone/users-devices.md](phone/users-devices.md) |
| Dial by Name Directory | 6 | [phone/users-devices.md](phone/users-devices.md) |
| Emergency Addresses | 5 | [phone/safety-emergency.md](phone/safety-emergency.md) |
| Emergency Service Locations | 6 | [phone/safety-emergency.md](phone/safety-emergency.md) |
| External Contacts | 5 | [phone/users-devices.md](phone/users-devices.md) |
| Fax | 8 | [phone/logs-media.md](phone/logs-media.md) |
| Firmware Update Rules | 6 | [phone/safety-emergency.md](phone/safety-emergency.md) |
| Group Call Pickup | 8 | [phone/call-flow.md](phone/call-flow.md) |
| Groups | 3 | [phone/settings-admin.md](phone/settings-admin.md) |
| Inbound Blocked List | 10 | [phone/safety-emergency.md](phone/safety-emergency.md) |
| IVR | 2 | [phone/call-flow.md](phone/call-flow.md) |
| Line Keys | 3 | [phone/users-devices.md](phone/users-devices.md) |
| Monitoring Groups | 9 | [phone/call-flow.md](phone/call-flow.md) |
| Outbound Calling | 24 | [phone/numbers-outbound.md](phone/numbers-outbound.md) |
| Phone Devices | 11 | [phone/users-devices.md](phone/users-devices.md) |
| Phone Numbers | 8 | [phone/numbers-outbound.md](phone/numbers-outbound.md) |
| Phone Plans | 2 | [phone/numbers-outbound.md](phone/numbers-outbound.md) |
| Phone Roles | 11 | [phone/settings-admin.md](phone/settings-admin.md) |
| Private Directory | 4 | [phone/users-devices.md](phone/users-devices.md) |
| Provider Exchange | 5 | [phone/numbers-outbound.md](phone/numbers-outbound.md) |
| Provision Templates | 5 | [phone/settings-admin.md](phone/settings-admin.md) |
| Recordings | 8 | [phone/logs-media.md](phone/logs-media.md) |
| Reports | 4 | [phone/logs-media.md](phone/logs-media.md) |
| Routing Rules | 5 | [phone/safety-emergency.md](phone/safety-emergency.md) |
| Setting Templates | 4 | [phone/settings-admin.md](phone/settings-admin.md) |
| Settings | 8 | [phone/settings-admin.md](phone/settings-admin.md) |
| Shared Line Appearance | 1 | [phone/call-flow.md](phone/call-flow.md) |
| Shared Line Group | 16 | [phone/call-flow.md](phone/call-flow.md) |
| Sites | 12 | [phone/numbers-outbound.md](phone/numbers-outbound.md) |
| SMS | 7 | [phone/logs-media.md](phone/logs-media.md) |
| SMS Campaign | 7 | [phone/logs-media.md](phone/logs-media.md) |
| SMS Consent | 1 | [phone/logs-media.md](phone/logs-media.md) |
| Users | 18 | [phone/users-devices.md](phone/users-devices.md) |
| Voicemails | 7 | [phone/logs-media.md](phone/logs-media.md) |
| Zoom Rooms | 10 | [phone/users-devices.md](phone/users-devices.md) |

## Detail Files

Open with `muse.read` when the task touches that subject; each holds the full endpoint table (method, path, summary, operation ID) for its tags.

- `~/workspace/custom-skills/rest-api/references/phone/call-flow.md` — 66 operations: auto receptionists, IVR, call queues, group call pickup, monitoring groups, shared line appearance and groups. Open for call routing and queue/receptionist work.
- `~/workspace/custom-skills/rest-api/references/phone/users-devices.md` — 76 operations: phone users, common areas, phone devices, device/extension line keys, Zoom Rooms, external contacts, private and dial-by-name directories. Open for provisioning people, areas, rooms, or hardware.
- `~/workspace/custom-skills/rest-api/references/phone/numbers-outbound.md` — 61 operations: account settings and customized outbound caller ID, billing accounts, sites, phone numbers (including BYOC), phone/calling plans, carrier reseller and provider exchange, and outbound-calling countries/regions and exception rules at account, site, user, and common-area level. Open for numbers, sites, carriers, or outbound rules.
- `~/workspace/custom-skills/rest-api/references/phone/logs-media.md` — 68 operations: call logs/history (account and user, including sync and AI call summary), recordings and transcripts, voicemails, fax, SMS sessions/messages, SMS campaigns and consent opt status, dashboard metrics (QoS, emergency-service location), and charge/operation-log reports. Open for anything read back after calls or messages.
- `~/workspace/custom-skills/rest-api/references/phone/safety-emergency.md` — 42 operations: alert settings, blocked list, inbound blocked rules and statistics, emergency addresses, emergency service locations, firmware update rules, and directory backup routing rules. Open for blocking, alerting, or emergency-location work.
- `~/workspace/custom-skills/rest-api/references/phone/settings-admin.md` — 41 operations: audio library, extension call-handling settings, group policies/settings, phone roles with members and targets, provision templates, setting templates, and account settings/policies, ported numbers, SIP groups and BYOC SIP trunks. Open for templates, roles, or account-level policy.
