# amazon-ssm

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

The whole API of Amazon Systems Manager in Swift: contracts, types and a signed HTTP client

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-ssm", branch: "main")`
- `.product(name: "Amazon SSM", package: "amazon-ssm")`
- `.product(name: "Amazon SSM HTTP Client", package: "amazon-ssm")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon SSM Test Support", package: "amazon-ssm")`

## Products

- `Amazon SSM` (library)
- `Amazon SSM HTTP Client` (library)
- `Amazon SSM Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `AmazonSSMContracts.API`

- `addTagsToResource(_:)`: `POST /`
- `associateOpsItemRelatedItem(_:)`: `POST /`
- `cancelCommand(_:)`: `POST /`
- `cancelMaintenanceWindowExecution(_:)`: `POST /`
- `createActivation(_:)`: `POST /`
- `createAssociation(_:)`: `POST /`
- `createAssociationBatch(_:)`: `POST /`
- `createCloudConnector(_:)`: `POST /`
- `createDocument(_:)`: `POST /`
- `createMaintenanceWindow(_:)`: `POST /`
- `createOpsItem(_:)`: `POST /`
- `createOpsMetadata(_:)`: `POST /`
- `createPatchBaseline(_:)`: `POST /`
- `createResourceDataSync(_:)`: `POST /`
- `deleteActivation(_:)`: `POST /`
- `deleteAssociation(_:)`: `POST /`
- `deleteCloudConnector(_:)`: `POST /`
- `deleteDocument(_:)`: `POST /`
- `deleteInventory(_:)`: `POST /`
- `deleteMaintenanceWindow(_:)`: `POST /`
- `deleteOpsItem(_:)`: `POST /`
- `deleteOpsMetadata(_:)`: `POST /`
- `deleteParameter(_:)`: `POST /`
- `deleteParameters(_:)`: `POST /`
- `deletePatchBaseline(_:)`: `POST /`
- `deleteResourceDataSync(_:)`: `POST /`
- `deleteResourcePolicy(_:)`: `POST /`
- `deregisterDefaultHostManagementConfiguration(_:)`: `POST /`
- `deregisterManagedInstance(_:)`: `POST /`
- `deregisterPatchBaselineForPatchGroup(_:)`: `POST /`
- `deregisterTargetFromMaintenanceWindow(_:)`: `POST /`
- `deregisterTaskFromMaintenanceWindow(_:)`: `POST /`
- `describeActivations(_:)`: `POST /`
- `describeAssociation(_:)`: `POST /`
- `describeAssociationExecutionTargets(_:)`: `POST /`
- `describeAssociationExecutions(_:)`: `POST /`
- `describeAutomationExecutions(_:)`: `POST /`
- `describeAutomationStepExecutions(_:)`: `POST /`
- `describeAvailablePatches(_:)`: `POST /`
- `describeDocument(_:)`: `POST /`
- `describeDocumentPermission(_:)`: `POST /`
- `describeEffectiveInstanceAssociations(_:)`: `POST /`
- `describeEffectivePatchesForPatchBaseline(_:)`: `POST /`
- `describeInstanceAssociationsStatus(_:)`: `POST /`
- `describeInstanceInformation(_:)`: `POST /`
- `describeInstancePatchStates(_:)`: `POST /`
- `describeInstancePatchStatesForPatchGroup(_:)`: `POST /`
- `describeInstancePatches(_:)`: `POST /`
- `describeInstanceProperties(_:)`: `POST /`
- `describeInventoryDeletions(_:)`: `POST /`
- `describeMaintenanceWindowExecutionTaskInvocations(_:)`: `POST /`
- `describeMaintenanceWindowExecutionTasks(_:)`: `POST /`
- `describeMaintenanceWindowExecutions(_:)`: `POST /`
- `describeMaintenanceWindowSchedule(_:)`: `POST /`
- `describeMaintenanceWindowTargets(_:)`: `POST /`
- `describeMaintenanceWindowTasks(_:)`: `POST /`
- `describeMaintenanceWindows(_:)`: `POST /`
- `describeMaintenanceWindowsForTarget(_:)`: `POST /`
- `describeOpsItems(_:)`: `POST /`
- `describeParameters(_:)`: `POST /`
- `describePatchBaselines(_:)`: `POST /`
- `describePatchGroupState(_:)`: `POST /`
- `describePatchGroups(_:)`: `POST /`
- `describePatchProperties(_:)`: `POST /`
- `describeSessions(_:)`: `POST /`
- `disassociateOpsItemRelatedItem(_:)`: `POST /`
- `getAccessToken(_:)`: `POST /`
- `getAutomationExecution(_:)`: `POST /`
- `getCalendarState(_:)`: `POST /`
- `getCloudConnector(_:)`: `POST /`
- `getCommandInvocation(_:)`: `POST /`
- `getConnectionStatus(_:)`: `POST /`
- `getDefaultPatchBaseline(_:)`: `POST /`
- `getDeployablePatchSnapshotForInstance(_:)`: `POST /`
- `getDocument(_:)`: `POST /`
- `getExecutionPreview(_:)`: `POST /`
- `getInventory(_:)`: `POST /`
- `getInventorySchema(_:)`: `POST /`
- `getMaintenanceWindow(_:)`: `POST /`
- `getMaintenanceWindowExecution(_:)`: `POST /`
- `getMaintenanceWindowExecutionTask(_:)`: `POST /`
- `getMaintenanceWindowExecutionTaskInvocation(_:)`: `POST /`
- `getMaintenanceWindowTask(_:)`: `POST /`
- `getOpsItem(_:)`: `POST /`
- `getOpsMetadata(_:)`: `POST /`
- `getOpsSummary(_:)`: `POST /`
- `getParameter(_:)`: `POST /`
- `getParameterHistory(_:)`: `POST /`
- `getParameters(_:)`: `POST /`
- `getParametersByPath(_:)`: `POST /`
- `getPatchBaseline(_:)`: `POST /`
- `getPatchBaselineForPatchGroup(_:)`: `POST /`
- `getResourcePolicies(_:)`: `POST /`
- `getServiceSetting(_:)`: `POST /`
- `labelParameterVersion(_:)`: `POST /`
- `listAssociationVersions(_:)`: `POST /`
- `listAssociations(_:)`: `POST /`
- `listCloudConnectors(_:)`: `POST /`
- `listCommandInvocations(_:)`: `POST /`
- `listCommands(_:)`: `POST /`
- `listComplianceItems(_:)`: `POST /`
- `listComplianceSummaries(_:)`: `POST /`
- `listDocumentMetadataHistory(_:)`: `POST /`
- `listDocumentVersions(_:)`: `POST /`
- `listDocuments(_:)`: `POST /`
- `listInventoryEntries(_:)`: `POST /`
- `listNodes(_:)`: `POST /`
- `listNodesSummary(_:)`: `POST /`
- `listOpsItemEvents(_:)`: `POST /`
- `listOpsItemRelatedItems(_:)`: `POST /`
- `listOpsMetadata(_:)`: `POST /`
- `listResourceComplianceSummaries(_:)`: `POST /`
- `listResourceDataSync(_:)`: `POST /`
- `listTagsForResource(_:)`: `POST /`
- `modifyDocumentPermission(_:)`: `POST /`
- `putComplianceItems(_:)`: `POST /`
- `putInventory(_:)`: `POST /`
- `putParameter(_:)`: `POST /`
- `putResourcePolicy(_:)`: `POST /`
- `registerDefaultHostManagementConfiguration(_:)`: `POST /`
- `registerDefaultPatchBaseline(_:)`: `POST /`
- `registerPatchBaselineForPatchGroup(_:)`: `POST /`
- `registerTargetWithMaintenanceWindow(_:)`: `POST /`
- `registerTaskWithMaintenanceWindow(_:)`: `POST /`
- `removeTagsFromResource(_:)`: `POST /`
- `resetServiceSetting(_:)`: `POST /`
- `resumeSession(_:)`: `POST /`
- `sendAutomationSignal(_:)`: `POST /`
- `sendCommand(_:)`: `POST /`
- `startAccessRequest(_:)`: `POST /`
- `startAssociationsOnce(_:)`: `POST /`
- `startAutomationExecution(_:)`: `POST /`
- `startChangeRequestExecution(_:)`: `POST /`
- `startExecutionPreview(_:)`: `POST /`
- `startSession(_:)`: `POST /`
- `stopAutomationExecution(_:)`: `POST /`
- `terminateSession(_:)`: `POST /`
- `unlabelParameterVersion(_:)`: `POST /`
- `updateAssociation(_:)`: `POST /`
- `updateAssociationStatus(_:)`: `POST /`
- `updateCloudConnector(_:)`: `POST /`
- `updateDocument(_:)`: `POST /`
- `updateDocumentDefaultVersion(_:)`: `POST /`
- `updateDocumentMetadata(_:)`: `POST /`
- `updateMaintenanceWindow(_:)`: `POST /`
- `updateMaintenanceWindowTarget(_:)`: `POST /`
- `updateMaintenanceWindowTask(_:)`: `POST /`
- `updateManagedInstanceRole(_:)`: `POST /`
- `updateOpsItem(_:)`: `POST /`
- `updateOpsMetadata(_:)`: `POST /`
- `updatePatchBaseline(_:)`: `POST /`
- `updateResourceDataSync(_:)`: `POST /`
- `updateServiceSetting(_:)`: `POST /`
- `validateCloudConnector(_:)`: `POST /`

## Laws

- `Amazon.SSM.API.Laws.reads(_:)`

## Left out

- A `clientToken` made for you. The five calls that take one (`createMaintenanceWindow`, `createPatchBaseline`, `deleteInventory`, `registerTargetWithMaintenanceWindow` and `registerTaskWithMaintenanceWindow`) send it only when you give it. Give a UUID, and the same one when the call is repeated.
- The session itself: `startSession` and `resumeSession` give the address and token of a WebSocket, and Session Manager's protocol over it is not here.
- The addresses of Amazon's partitions in China and of its isolated regions: give `HTTP.Client.origin` an address of your own.
- Going through the pages of a list by itself: a reply holds `nextToken`, which the next call takes.
- Waiting until a command has run: ask `getCommandInvocation` again.
- The members Amazon adds to some refusals beside the code and the message, such as `ResourceId` and `ParameterNames`: `Amazon.SSM.Failure.Reason` does not hold them.

## Notice

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, 154 operations, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/2db75858fb106a3570a7f936172e785c7b2f12c1/models/ssm/service/2014-11-06/ssm-2014-11-06.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.

`swift run --traits Generator "Amazon SSM Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.SSM.client(credential:region:now:over:)` signs each call.

A type that holds a value Amazon calls sensitive, such as the value of a parameter, the parameters of a command or a temporary credential, prints `hidden` in its place, and a failure holds no part of a reply it could not read. The value itself, once taken out, prints as any text: do not log it.
