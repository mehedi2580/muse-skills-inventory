# Zoom Phone — Users and Devices Endpoints

Phone users, common areas, devices, line keys, Zoom Rooms, external contacts, and private and dial-by-name directories. Endpoint inventory mirrored from the official Zoom API Hub OpenAPI document; see [../phone.md](../phone.md) for the canonical source, base URL, and scope notes.

## Users

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/users` | List phone users | `listPhoneUsers` |
| POST | `/phone/users/batch` | Batch add users | `batchAddUsers` |
| PUT | `/phone/users/batch` | Update multiple users' properties in batch | `updateUsersPropertiesInBatch` |
| GET | `/phone/users/{userId}` | Get a user's profile | `phoneUser` |
| PATCH | `/phone/users/{userId}` | Update a user's profile | `updateUserProfile` |
| POST | `/phone/users/{userId}/calling_plans` | Assign calling plan to a user | `assignCallingPlan` |
| PUT | `/phone/users/{userId}/calling_plans` | Update user's calling plan | `updateCallingPlan` |
| DELETE | `/phone/users/{userId}/calling_plans/{planType}` | Unassign user's calling plan | `unassignCallingPlan` |
| DELETE | `/phone/users/{userId}/outbound_caller_id/customized_numbers` | Remove users' customized outbound caller ID phone numbers | `deleteUserOutboundCallerNumbers` |
| GET | `/phone/users/{userId}/outbound_caller_id/customized_numbers` | List users' phone numbers for a customized outbound caller ID | `listUserCustomizeOutboundCallerNumbers` |
| POST | `/phone/users/{userId}/outbound_caller_id/customized_numbers` | Add phone numbers for users' customized outbound caller ID | `addUserOutboundCallerNumbers` |
| GET | `/phone/users/{userId}/policies/{policyType}` | Get user policy details | `GetUserPolicyDetails` |
| PATCH | `/phone/users/{userId}/policies/{policyType}` | Update user policy | `updateUserPolicy` |
| GET | `/phone/users/{userId}/settings` | Get a user's profile settings | `phoneUserSettings` |
| PATCH | `/phone/users/{userId}/settings` | Update a user's profile settings | `updateUserSettings` |
| DELETE | `/phone/users/{userId}/settings/{settingType}` | Delete a user's shared access setting | `deleteUserSetting` |
| PATCH | `/phone/users/{userId}/settings/{settingType}` | Update a user's shared access setting | `updateUserSetting` |
| POST | `/phone/users/{userId}/settings/{settingType}` | Add a user's shared access setting | `addUserSetting` |

## Common Areas

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/common_areas` | List common areas | `listCommonAreas` |
| POST | `/phone/common_areas` | Add a common area | `addCommonArea` |
| POST | `/phone/common_areas/activation_code` | Generate activation codes for common areas | `Generateactivationcodesforcommonareas` |
| GET | `/phone/common_areas/activation_codes` | List activation codes | `listActivationCodes` |
| POST | `/phone/common_areas/template_id/{templateId}` | Apply template to common areas | `ApplyTemplatetoCommonAreas` |
| DELETE | `/phone/common_areas/{commonAreaId}` | Delete a common area | `deleteCommonArea` |
| GET | `/phone/common_areas/{commonAreaId}` | Get common area details | `getACommonArea` |
| PATCH | `/phone/common_areas/{commonAreaId}` | Update common area | `updateCommonArea` |
| POST | `/phone/common_areas/{commonAreaId}/calling_plans` | Assign calling plans to a common area | `assignCallingPlansToCommonArea` |
| DELETE | `/phone/common_areas/{commonAreaId}/calling_plans/{type}` | Unassign a calling plan from the common area | `unassignCallingPlansFromCommonArea` |
| POST | `/phone/common_areas/{commonAreaId}/phone_numbers` | Assign phone numbers to a common area | `assignPhoneNumbersToCommonArea` |
| DELETE | `/phone/common_areas/{commonAreaId}/phone_numbers/{phoneNumberId}` | Unassign phone numbers from common area | `unassignPhoneNumbersFromCommonArea` |
| PATCH | `/phone/common_areas/{commonAreaId}/pin_code` | Update common area pin code | `UpdateCommonAreaPinCode` |
| GET | `/phone/common_areas/{commonAreaId}/settings` | Get common area settings | `getCommonAreaSettings` |
| DELETE | `/phone/common_areas/{commonAreaId}/settings/{settingType}` | Delete common area setting | `deleteCommonAreaSetting` |
| PATCH | `/phone/common_areas/{commonAreaId}/settings/{settingType}` | Update common area setting | `UpdateCommonAreaSetting` |
| POST | `/phone/common_areas/{commonAreaId}/settings/{settingType}` | Add common area setting | `AddCommonAreaSetting` |

## Phone Devices

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/devices` | List devices | `listPhoneDevices` |
| POST | `/phone/devices` | Add a device | `addPhoneDevice` |
| POST | `/phone/devices/sync` | Sync deskphones | `syncPhoneDevice` |
| DELETE | `/phone/devices/{deviceId}` | Delete a device | `deleteADevice` |
| GET | `/phone/devices/{deviceId}` | Get device details | `getADevice` |
| PATCH | `/phone/devices/{deviceId}` | Update a device | `updateADevice` |
| POST | `/phone/devices/{deviceId}/extensions` | Assign an entity to a device | `addExtensionsToADevice` |
| DELETE | `/phone/devices/{deviceId}/extensions/{extensionId}` | Unassign an entity from the device | `deleteExtensionFromADevice` |
| PUT | `/phone/devices/{deviceId}/provision_templates` | Update provision template of a device | `updateProvisionTemplateToDevice` |
| POST | `/phone/devices/{deviceId}/reboot` | Reboot a desk phone | `rebootPhoneDevice` |
| GET | `/phone/smartphones` | List Smartphones | `ListSmartphones` |

## Device Line Keys

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/devices/{deviceId}/line_keys` | Get device line keys information | `listDeviceLineKeySetting` |
| PATCH | `/phone/devices/{deviceId}/line_keys` | Batch update device line key position | `batchUpdateDeviceLineKeySetting` |

## Line Keys

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/extension/{extensionId}/line_keys` | Get line key position and settings information | `listLineKeySetting` |
| PATCH | `/phone/extension/{extensionId}/line_keys` | Batch update line key position and settings information | `BatchUpdateLineKeySetting` |
| DELETE | `/phone/extension/{extensionId}/line_keys/{lineKeyId}` | Delete a line key setting. | `DeleteLineKey` |

## Zoom Rooms

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/rooms` | List Zoom Rooms under Zoom Phone license | `listZoomRooms` |
| POST | `/phone/rooms` | Add a Zoom Room to a Zoom Phone | `addZoomRoom` |
| GET | `/phone/rooms/unassigned` | List Zoom Rooms without Zoom Phone assignment | `listUnassignedZoomRooms` |
| DELETE | `/phone/rooms/{roomId}` | Remove a Zoom Room from a ZP account | `RemoveZoomRoom` |
| GET | `/phone/rooms/{roomId}` | Get a Zoom Room under Zoom Phone license | `getZoomRoom` |
| PATCH | `/phone/rooms/{roomId}` | Update a Zoom Room under Zoom Phone license | `updateZoomRoom` |
| POST | `/phone/rooms/{roomId}/calling_plans` | Assign calling plans to a Zoom Room | `assignCallingPlanToRoom` |
| DELETE | `/phone/rooms/{roomId}/calling_plans/{type}` | Remove a calling plan from a Zoom Room | `unassignCallingPlanFromRoom` |
| POST | `/phone/rooms/{roomId}/phone_numbers` | Assign phone numbers to a Zoom Room | `assignPhoneNumberToZoomRoom` |
| DELETE | `/phone/rooms/{roomId}/phone_numbers/{phoneNumberId}` | Remove a phone number from a Zoom Room | `UnassignPhoneNumberFromZoomRoom` |

## External Contacts

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/external_contacts` | List external contacts | `listExternalContacts` |
| POST | `/phone/external_contacts` | Add an external contact | `addExternalContact` |
| DELETE | `/phone/external_contacts/{externalContactId}` | Delete an external contact | `deleteAExternalContact` |
| GET | `/phone/external_contacts/{externalContactId}` | Get external contact details | `getAExternalContact` |
| PATCH | `/phone/external_contacts/{externalContactId}` | Update external contact | `updateExternalContact` |

## Private Directory

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/private_directory/members` | List private directory members | `listPrivateDirectoryMembers` |
| POST | `/phone/private_directory/members` | Add members to a private directory | `addMembersToAPrivateDirectory` |
| DELETE | `/phone/private_directory/members/{extensionId}` | Remove a member from a private directory | `removeAMemberFromAPrivateDirectory` |
| PATCH | `/phone/private_directory/members/{extensionId}` | Update a private directory member | `updateAPrivateDirectoryMember` |

## Dial by Name Directory

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| DELETE | `/phone/dial_by_name_directory/extensions` | Delete users from a directory | `DeleteUsersFromDirectory` |
| GET | `/phone/dial_by_name_directory/extensions` | List users in directory | `ListUsersFromDirectory` |
| POST | `/phone/dial_by_name_directory/extensions` | Add users to a directory | `AddUsersToDirectory` |
| DELETE | `/phone/sites/{siteId}/dial_by_name_directory/extensions` | Delete users from a directory of a site | `DeleteUsersFromDirectoryBySite` |
| GET | `/phone/sites/{siteId}/dial_by_name_directory/extensions` | List users in a directory by site | `ListUsersFromDirectoryBySite` |
| POST | `/phone/sites/{siteId}/dial_by_name_directory/extensions` | Add users to a directory of a site | `AddUsersToDirectoryBySite` |
