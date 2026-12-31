# Zoom Phone — Blocking, Alerts, and Emergency Endpoints

Blocked lists, inbound blocking, alerts, emergency addresses and locations, firmware, and routing rules. Endpoint inventory mirrored from the official Zoom API Hub OpenAPI document; see [../phone.md](../phone.md) for the canonical source, base URL, and scope notes.

## Alerts

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/alert_settings` | List alert settings with paging query | `ListAlertSettingsWithPagingQuery` |
| POST | `/phone/alert_settings` | Add an alert setting | `AddAnAlertSetting` |
| DELETE | `/phone/alert_settings/{alertSettingId}` | Delete an alert setting | `DeleteAnAlertSetting` |
| GET | `/phone/alert_settings/{alertSettingId}` | Get alert setting details | `GetAlertSettingDetails` |
| PATCH | `/phone/alert_settings/{alertSettingId}` | Update an alert setting | `UpdateAnAlertSetting` |

## Blocked List

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/blocked_list` | List blocked lists | `listBlockedList` |
| POST | `/phone/blocked_list` | Create a blocked list | `addAnumberToBlockedList` |
| DELETE | `/phone/blocked_list/{blockedListId}` | Delete a blocked list | `deleteABlockedList` |
| GET | `/phone/blocked_list/{blockedListId}` | Get blocked list details | `getABlockedList` |
| PATCH | `/phone/blocked_list/{blockedListId}` | Update a blocked list | `updateBlockedList` |

## Inbound Blocked List

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| DELETE | `/phone/extension/{extensionId}/inbound_blocked/rules` | Delete an extension's inbound block rule | `DeleteExtensiontLevelInboundBlockRules` |
| GET | `/phone/extension/{extensionId}/inbound_blocked/rules` | List an extension's inbound block rules | `ListExtensionLevelInboundBlockRules` |
| POST | `/phone/extension/{extensionId}/inbound_blocked/rules` | Add an extension's inbound block rule | `AddExtensiontLevelInboundBlockRules` |
| DELETE | `/phone/inbound_blocked/extension_rules/statistics` | Delete an account's inbound blocked statistics | `DeleteAccountLevelInboundBlockedStatistics` |
| GET | `/phone/inbound_blocked/extension_rules/statistics` | List an account's inbound blocked statistics | `ListAccountLevelInboundBlockedStatistics` |
| PATCH | `/phone/inbound_blocked/extension_rules/statistics/blocked_for_all` | Mark a phone number as blocked for all extensions | `MarkPhoneNumberAsBlockedForAllExtensions` |
| DELETE | `/phone/inbound_blocked/rules` | Delete an account's inbound block rule | `DeleteAccountLevelInboundBlockRules` |
| GET | `/phone/inbound_blocked/rules` | List an account's inbound block rules | `ListAccountLevelInboundBlockRules` |
| POST | `/phone/inbound_blocked/rules` | Add an account's inbound block rule | `AddAccountLevelInboundBlockRules` |
| PATCH | `/phone/inbound_blocked/rules/{blockedRuleId}` | Update an account's inbound block rule | `UpdateAccountLevelInboundBlockRule` |

## Emergency Addresses

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/emergency_addresses` | List emergency addresses | `listEmergencyAddresses` |
| POST | `/phone/emergency_addresses` | Add an emergency address | `addEmergencyAddress` |
| DELETE | `/phone/emergency_addresses/{emergencyAddressId}` | Delete an emergency address | `deleteEmergencyAddress` |
| GET | `/phone/emergency_addresses/{emergencyAddressId}` | Get emergency address details | `getEmergencyAddress` |
| PATCH | `/phone/emergency_addresses/{emergencyAddressId}` | Update an emergency address | `updateEmergencyAddress` |

## Emergency Service Locations

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| POST | `/phone/batch_locations` | Batch add emergency service locations | `batchAddLocations` |
| GET | `/phone/locations` | List emergency service locations | `listLocations` |
| POST | `/phone/locations` | Add an emergency service location | `addLocation` |
| DELETE | `/phone/locations/{locationId}` | Delete an emergency location | `deleteLocation` |
| GET | `/phone/locations/{locationId}` | Get emergency service location details | `getLocation` |
| PATCH | `/phone/locations/{locationId}` | Update emergency service location | `updateLocation` |

## Firmware Update Rules

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/firmware_update_rules` | List firmware update rules | `ListFirmwareRules` |
| POST | `/phone/firmware_update_rules` | Add a firmware update rule | `AddFirmwareRule` |
| DELETE | `/phone/firmware_update_rules/{ruleId}` | Delete firmware update rule | `DeleteFirmwareUpdateRule` |
| GET | `/phone/firmware_update_rules/{ruleId}` | Get firmware update rule information | `GetFirmwareRuleDetail` |
| PATCH | `/phone/firmware_update_rules/{ruleId}` | Update firmware update rule | `UpdateFirmwareRule` |
| GET | `/phone/firmwares` | List updatable firmwares | `ListFirmwares` |

## Routing Rules

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/routing_rules` | List directory backup routing rules | `listRoutingRule` |
| POST | `/phone/routing_rules` | Add directory backup routing rule | `addRoutingRule` |
| DELETE | `/phone/routing_rules/{routingRuleId}` | Delete directory backup routing rule | `deleteRoutingRule` |
| GET | `/phone/routing_rules/{routingRuleId}` | Get directory backup routing rule | `getRoutingRule` |
| PATCH | `/phone/routing_rules/{routingRuleId}` | Update directory backup routing rule | `updateRoutingRule` |
