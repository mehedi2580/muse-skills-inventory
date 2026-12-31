# Zoom Phone — Settings and Administration Endpoints

Audio library, call handling, groups, phone roles, provision and setting templates, and account settings. Endpoint inventory mirrored from the official Zoom API Hub OpenAPI document; see [../phone.md](../phone.md) for the canonical source, base URL, and scope notes.

## Audio Library

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| DELETE | `/phone/audios/{audioId}` | Delete an audio item | `DeleteAudioItem` |
| GET | `/phone/audios/{audioId}` | Get an audio item | `GetAudioItem` |
| PATCH | `/phone/audios/{audioId}` | Update an audio item | `UpdateAudioItem` |
| GET | `/phone/users/{userId}/audios` | List audio items | `ListAudioItems` |
| POST | `/phone/users/{userId}/audios` | Add an audio item for text-to-speech conversion | `AddAnAudio` |
| POST | `/phone/users/{userId}/audios/batch` | Add audio items | `AddAudioItem` |

## Call Handling

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/extension/{extensionId}/call_handling/settings` | Get call handling settings | `getCallHandling` |
| DELETE | `/phone/extension/{extensionId}/call_handling/settings/{settingType}` | Delete a call handling setting | `deleteCallHandling` |
| PATCH | `/phone/extension/{extensionId}/call_handling/settings/{settingType}` | Update a call handling setting | `updateCallHandling` |
| POST | `/phone/extension/{extensionId}/call_handling/settings/{settingType}` | Add a call handling setting | `addCallHandling` |

## Groups

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/groups/{groupId}/policies/{policyType}` | Get group policy details | `GetGroupPolicyDetails` |
| PATCH | `/phone/groups/{groupId}/policies/{policyType}` | Update group policy | `updateGroupPolicy` |
| GET | `/phone/groups/{groupId}/settings` | Get group phone settings | `getGroupPhoneSettings` |

## Phone Roles

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/roles` | List phone roles | `ListPhoneRoles` |
| POST | `/phone/roles` | Duplicate a phone role | `DuplicatePhoneRole` |
| DELETE | `/phone/roles/{roleId}` | Delete a phone role | `DeletePhoneRole` |
| GET | `/phone/roles/{roleId}` | Get role information | `getRoleInformation` |
| PATCH | `/phone/roles/{roleId}` | Update a phone role | `UpdatePhoneRole` |
| DELETE | `/phone/roles/{roleId}/members` | Delete members in a role | `DelRoleMembers` |
| GET | `/phone/roles/{roleId}/members` | List members in a role | `ListRoleMembers` |
| POST | `/phone/roles/{roleId}/members` | Add members to roles | `AddRoleMembers` |
| DELETE | `/phone/roles/{roleId}/targets` | Delete phone role targets | `DeletePhoneRoleTargets` |
| GET | `/phone/roles/{roleId}/targets` | List phone role targets | `ListPhoneRoleTargets` |
| POST | `/phone/roles/{roleId}/targets` | Add phone role targets | `AddPhoneRoleTargets` |

## Provision Templates

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/provision_templates` | List provision templates | `listAccountProvisionTemplate` |
| POST | `/phone/provision_templates` | Add a provision template | `addProvisionTemplate` |
| DELETE | `/phone/provision_templates/{templateId}` | Delete a provision template | `deleteProvisionTemplate` |
| GET | `/phone/provision_templates/{templateId}` | Get a provision template | `GetProvisionTemplate` |
| PATCH | `/phone/provision_templates/{templateId}` | Update a provision template | `updateProvisionTemplate` |

## Setting Templates

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/setting_templates` | List setting templates | `listSettingTemplates` |
| POST | `/phone/setting_templates` | Add a setting template | `addSettingTemplate` |
| GET | `/phone/setting_templates/{templateId}` | Get setting template details | `getSettingTemplate` |
| PATCH | `/phone/setting_templates/{templateId}` | Update a setting template | `updateSettingTemplate` |

## Settings

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/policies/{policyType}` | Get account policy details | `GetAccountPolicyDetails` |
| PATCH | `/phone/policies/{policyType}` | Update account policy | `updateAccountPolicy` |
| GET | `/phone/ported_numbers/orders` | List ported numbers | `listPortedNumbers` |
| GET | `/phone/ported_numbers/orders/{orderId}` | Get ported numbers details | `getPortedNumbersDetails` |
| GET | `/phone/settings` | Get phone account settings | `phoneSetting` |
| PATCH | `/phone/settings` | Update phone account settings | `updatePhoneSettings` |
| GET | `/phone/sip_groups` | List SIP groups | `listSipGroups` |
| GET | `/phone/sip_trunk/trunks` | List BYOC SIP trunks | `listBYOCSIPTrunk` |
