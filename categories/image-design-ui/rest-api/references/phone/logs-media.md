# Zoom Phone — Logs, Recordings, Fax, and SMS Endpoints

Call logs and history, recordings, voicemail, fax, SMS, dashboard metrics, and reports. Endpoint inventory mirrored from the official Zoom API Hub OpenAPI document; see [../phone.md](../phone.md) for the canonical source, base URL, and scope notes.

## Call Logs

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/call_element/{callElementId}` | Get call element | `getCallElement` |
| GET | `/phone/call_history` | Get account's call history | `accountCallHistory` |
| GET | `/phone/call_history/{callHistoryUuid}` | Get call history | `getCallPath` |
| PATCH | `/phone/call_history/{callLogId}/client_code` | Add a client code to a call history | `addClientCodeToCallHistory` |
| GET | `/phone/call_history_detail/{callHistoryId}` | Get call history detail | `getCallHistoryDetail` |
| GET | `/phone/call_logs` | Get account's call logs | `accountCallLogs` |
| GET | `/phone/call_logs/{callLogId}` | Get call log details | `getCallLogDetails` |
| PUT | `/phone/call_logs/{callLogId}/client_code` | Add a client code to a call log | `addClientCodeToCallLog` |
| GET | `/phone/user/{userId}/ai_call_summary/{aiCallSummaryId}` | Get User AI Call Summary Detail | `getUserAICallSummary` |
| GET | `/phone/users/{userId}/call_history` | Get user's call history | `phoneUserCallHistory` |
| GET | `/phone/users/{userId}/call_history/sync` | Sync user's call history | `syncUserCallHistory` |
| DELETE | `/phone/users/{userId}/call_history/{callLogId}` | Delete a user's call history | `deleteUserCallHistory` |
| GET | `/phone/users/{userId}/call_logs` | Get user's call logs | `phoneUserCallLogs` |
| GET | `/phone/users/{userId}/call_logs/sync` | Sync user's call logs | `syncUserCallLogs` |
| DELETE | `/phone/users/{userId}/call_logs/{callLogId}` | Delete a user's call log | `deleteCallLog` |

## Recordings

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/call_logs/{id}/recordings` | Get recording by call ID | `getPhoneRecordingsByCallIdOrCallLogId` |
| GET | `/phone/recording/download/{fileId}` | Download a phone recording | `phoneDownloadRecordingFile` |
| GET | `/phone/recording_transcript/download/{recordingId}` | Download a phone recording transcript | `phoneDownloadRecordingTranscript` |
| GET | `/phone/recordings` | Get call recordings | `getPhoneRecordings` |
| DELETE | `/phone/recordings/{recordingId}` | Delete a call recording | `deleteCallRecording` |
| PATCH | `/phone/recordings/{recordingId}` | Update auto delete field | `UpdateAutoDeleteField` |
| PUT | `/phone/recordings/{recordingId}/status` | Update Recording Status | `UpdateRecordingStatus` |
| GET | `/phone/users/{userId}/recordings` | Get user's recordings | `phoneUserRecordings` |

## Voicemails

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/users/{userId}/call_logs/{id}/voice_mail` | Get user voicemail details from a call log | `getVoicemailDetailsByCallIdOrCallLogId` |
| GET | `/phone/users/{userId}/voice_mails` | Get user's voicemails | `phoneUserVoiceMails` |
| GET | `/phone/voice_mails` | Get account voicemails | `accountVoiceMails` |
| GET | `/phone/voice_mails/download/{fileId}` | Download a phone voicemail | `phoneDownloadVoicemailFile` |
| DELETE | `/phone/voice_mails/{voicemailId}` | Delete a voicemail | `deleteVoicemail` |
| GET | `/phone/voice_mails/{voicemailId}` | Get voicemail details | `getVoicemailDetails` |
| PATCH | `/phone/voice_mails/{voicemailId}` | Update Voicemail Read Status | `updateVoicemailReadStatus` |

## Fax

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| POST | `/fax/files` | Upload fax file | `UploadFaxFiles` |
| GET | `/phone/extension/{extensionId}/fax/logs` | Get extension's fax logs | `Getuser'sfaxlogs` |
| POST | `/phone/fax/documents` | Send fax | `SendEFax` |
| GET | `/phone/fax/logs` | Get account's fax logs | `GetAccount'sFaxLogs` |
| DELETE | `/phone/fax/logs/{faxLogId}` | Delete fax log | `DeleteFaxLog` |
| GET | `/phone/fax/logs/{faxLogId}` | Get fax log details | `GetFaxLogDetails` |
| PATCH | `/phone/fax/logs/{faxLogId}` | Update fax log read status | `UpdateFaxLogReadStatus` |
| GET | `/phone/fax/logs/{faxLogId}/file/{fileId}` | Download fax file | `Downloadfaxfile` |

## SMS

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| POST | `/phone/sms/messages` | Post SMS message | `postSmsMessage` |
| GET | `/phone/sms/sessions` | Get account's SMS sessions | `accountSmsSession` |
| GET | `/phone/sms/sessions/{sessionId}` | Get SMS session details | `smsSessionDetails` |
| GET | `/phone/sms/sessions/{sessionId}/messages/{messageId}` | Get SMS by message ID | `smsByMessageId` |
| GET | `/phone/sms/sessions/{sessionId}/sync` | Sync SMS by session ID | `smsSessionSync` |
| GET | `/phone/users/{userId}/sms/sessions` | Get user's SMS sessions | `userSmsSession` |
| GET | `/phone/users/{userId}/sms/sessions/sync` | List user's SMS sessions in descending order | `GetSmsSessions` |

## SMS Campaign

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/sms_campaigns` | List SMS campaigns | `listAccountSMSCampaigns` |
| GET | `/phone/sms_campaigns/{smsCampaignId}` | Get an SMS campaign | `GetSMSCampaign` |
| POST | `/phone/sms_campaigns/{smsCampaignId}/phone_numbers` | Assign a phone number to SMS campaign | `assignCampaignPhoneNumbers` |
| GET | `/phone/sms_campaigns/{smsCampaignId}/phone_numbers/opt_status` | List opt statuses of phone numbers assigned to SMS campaign | `getNumberCampaignOptStatus` |
| PATCH | `/phone/sms_campaigns/{smsCampaignId}/phone_numbers/opt_status` | Update opt statuses of phone numbers assigned to SMS campaign | `updateNumberCampaignOptStatus` |
| DELETE | `/phone/sms_campaigns/{smsCampaignId}/phone_numbers/{phoneNumberId}` | Unassign a phone number | `unassignCampaignPhoneNumber` |
| GET | `/phone/user/{userId}/sms_campaigns/phone_numbers/opt_status` | List user's opt statuses of phone numbers | `getUserNumberCampaignOptStatus` |

## SMS Consent

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/sms_consent/{consentId}/phone_numbers/opt_status` | List opt statuses of phone numbers assigned to SMS consent | `getNumberConsentOptStatus` |

## Dashboard

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/metrics/call_logs` | List call logs | `listCallLogsMetrics` |
| GET | `/phone/metrics/call_logs/{callId}/qos` | Get call QoS | `getCallQoS` |
| GET | `/phone/metrics/call_logs/{call_id}` | Get call details from call log | `getCallLogMetricsDetails` |
| GET | `/phone/metrics/emergency_services/default_emergency_address/users` | List default emergency address users | `listUserDefaultEmergencyAddress` |
| GET | `/phone/metrics/emergency_services/detectable_personal_location/users` | List detectable personal location users | `listUserDetectablePersonalLocation` |
| GET | `/phone/metrics/emergency_services/location_sharing_permission/users` | List users permission for location sharing | `listUserLocationSharingPermission` |
| GET | `/phone/metrics/emergency_services/nomadic_emergency_services/users` | List nomadic emergency services users | `listUserNomadicEmergencyServices` |
| GET | `/phone/metrics/emergency_services/realtime_location/devices` | List real time location for IP phones | `listPhoneRealtimelocation` |
| GET | `/phone/metrics/emergency_services/realtime_location/users` | List real time location for users | `listUserRealtimeLocation` |
| GET | `/phone/metrics/location_tracking` | List tracked locations | `listTrackedLocations` |
| GET | `/phone/metrics/past_calls` | List past call metrics | `listPastCallMetrics` |

## Reports

| Method | Endpoint | Summary | Operation ID |
|--------|----------|---------|-------------|
| GET | `/phone/reports/call_charges` | Get call charges usage report | `GetCallChargesUsageReport` |
| GET | `/phone/reports/fax_charges` | Get fax charges usage report | `Getfaxchargesusagereport` |
| GET | `/phone/reports/operationlogs` | Get operation logs report | `getPSOperationLogs` |
| GET | `/phone/reports/sms_charges` | Get SMS/MMS charges usage report | `GetSMSChargesUsageReport` |
