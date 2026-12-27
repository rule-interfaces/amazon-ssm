public import Amazon_SSM_Contracts_1
public import Amazon_SSM_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AmazonSSMContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            func addTagsToResource(_ request: AmazonSSMContracts1.Request.AddTagsToResource) async throws(Amazon.SSM.Failure)
            func associateOpsItemRelatedItem(_ request: AmazonSSMContracts1.Request.AssociateOpsItemRelatedItem) async throws(Amazon.SSM.Failure) -> Amazon.SSM.AssociateOpsItemRelatedItemResponse
            func cancelCommand(_ request: AmazonSSMContracts1.Request.CancelCommand) async throws(Amazon.SSM.Failure)
            func cancelMaintenanceWindowExecution(
                _ request: AmazonSSMContracts1.Request.CancelMaintenanceWindowExecution
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CancelMaintenanceWindowExecutionResult
            func createActivation(_ request: AmazonSSMContracts1.Request.CreateActivation) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateActivationResult
            func createAssociation(_ request: AmazonSSMContracts1.Request.CreateAssociation) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateAssociationResult
            func createAssociationBatch(_ request: AmazonSSMContracts1.Request.CreateAssociationBatch) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateAssociationBatchResult
            func createCloudConnector(_ request: AmazonSSMContracts1.Request.CreateCloudConnector) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateCloudConnectorResult
            func createDocument(_ request: AmazonSSMContracts1.Request.CreateDocument) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateDocumentResult
            func createMaintenanceWindow(_ request: AmazonSSMContracts1.Request.CreateMaintenanceWindow) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateMaintenanceWindowResult
            func createOpsItem(_ request: AmazonSSMContracts1.Request.CreateOpsItem) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateOpsItemResponse
            func createOpsMetadata(_ request: AmazonSSMContracts1.Request.CreateOpsMetadata) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateOpsMetadataResult
            func createPatchBaseline(_ request: AmazonSSMContracts1.Request.CreatePatchBaseline) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreatePatchBaselineResult
            func createResourceDataSync(_ request: AmazonSSMContracts1.Request.CreateResourceDataSync) async throws(Amazon.SSM.Failure)
            func deleteActivation(_ request: AmazonSSMContracts1.Request.DeleteActivation) async throws(Amazon.SSM.Failure)
            func deleteAssociation(_ request: AmazonSSMContracts1.Request.DeleteAssociation) async throws(Amazon.SSM.Failure)
            func deleteCloudConnector(_ request: AmazonSSMContracts1.Request.DeleteCloudConnector) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeleteCloudConnectorResult
            func deleteDocument(_ request: AmazonSSMContracts1.Request.DeleteDocument) async throws(Amazon.SSM.Failure)
            func deleteInventory(_ request: AmazonSSMContracts1.Request.DeleteInventory) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeleteInventoryResult
            func deleteMaintenanceWindow(_ request: AmazonSSMContracts1.Request.DeleteMaintenanceWindow) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeleteMaintenanceWindowResult
            func deleteOpsItem(_ request: AmazonSSMContracts1.Request.DeleteOpsItem) async throws(Amazon.SSM.Failure)
            func deleteOpsMetadata(_ request: AmazonSSMContracts1.Request.DeleteOpsMetadata) async throws(Amazon.SSM.Failure)
            func deleteParameter(_ request: AmazonSSMContracts1.Request.DeleteParameter) async throws(Amazon.SSM.Failure)
            func deleteParameters(_ request: AmazonSSMContracts1.Request.DeleteParameters) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeleteParametersResult
            func deletePatchBaseline(_ request: AmazonSSMContracts1.Request.DeletePatchBaseline) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeletePatchBaselineResult
            func deleteResourceDataSync(_ request: AmazonSSMContracts1.Request.DeleteResourceDataSync) async throws(Amazon.SSM.Failure)
            func deleteResourcePolicy(_ request: AmazonSSMContracts1.Request.DeleteResourcePolicy) async throws(Amazon.SSM.Failure)
            func deregisterDefaultHostManagementConfiguration(_ request: AmazonSSMContracts1.Request.DeregisterDefaultHostManagementConfiguration) async throws(Amazon.SSM.Failure)
            func deregisterManagedInstance(_ request: AmazonSSMContracts1.Request.DeregisterManagedInstance) async throws(Amazon.SSM.Failure)
            func deregisterPatchBaselineForPatchGroup(
                _ request: AmazonSSMContracts1.Request.DeregisterPatchBaselineForPatchGroup
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeregisterPatchBaselineForPatchGroupResult
            func deregisterTargetFromMaintenanceWindow(
                _ request: AmazonSSMContracts1.Request.DeregisterTargetFromMaintenanceWindow
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeregisterTargetFromMaintenanceWindowResult
            func deregisterTaskFromMaintenanceWindow(
                _ request: AmazonSSMContracts1.Request.DeregisterTaskFromMaintenanceWindow
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeregisterTaskFromMaintenanceWindowResult
            func describeActivations(_ request: AmazonSSMContracts1.Request.DescribeActivations) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeActivationsResult
            func describeAssociation(_ request: AmazonSSMContracts1.Request.DescribeAssociation) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAssociationResult
            func describeAssociationExecutionTargets(
                _ request: AmazonSSMContracts1.Request.DescribeAssociationExecutionTargets
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAssociationExecutionTargetsResult
            func describeAssociationExecutions(_ request: AmazonSSMContracts1.Request.DescribeAssociationExecutions) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAssociationExecutionsResult
            func describeAutomationExecutions(_ request: AmazonSSMContracts1.Request.DescribeAutomationExecutions) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAutomationExecutionsResult
            func describeAutomationStepExecutions(
                _ request: AmazonSSMContracts1.Request.DescribeAutomationStepExecutions
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAutomationStepExecutionsResult
            func describeAvailablePatches(_ request: AmazonSSMContracts1.Request.DescribeAvailablePatches) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAvailablePatchesResult
            func describeDocument(_ request: AmazonSSMContracts1.Request.DescribeDocument) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeDocumentResult
            func describeDocumentPermission(_ request: AmazonSSMContracts1.Request.DescribeDocumentPermission) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeDocumentPermissionResponse
            func describeEffectiveInstanceAssociations(
                _ request: AmazonSSMContracts1.Request.DescribeEffectiveInstanceAssociations
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeEffectiveInstanceAssociationsResult
            func describeEffectivePatchesForPatchBaseline(
                _ request: AmazonSSMContracts1.Request.DescribeEffectivePatchesForPatchBaseline
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeEffectivePatchesForPatchBaselineResult
            func describeInstanceAssociationsStatus(
                _ request: AmazonSSMContracts1.Request.DescribeInstanceAssociationsStatus
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstanceAssociationsStatusResult
            func describeInstanceInformation(_ request: AmazonSSMContracts1.Request.DescribeInstanceInformation) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstanceInformationResult
            func describeInstancePatchStates(_ request: AmazonSSMContracts1.Request.DescribeInstancePatchStates) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstancePatchStatesResult
            func describeInstancePatchStatesForPatchGroup(
                _ request: AmazonSSMContracts1.Request.DescribeInstancePatchStatesForPatchGroup
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstancePatchStatesForPatchGroupResult
            func describeInstancePatches(_ request: AmazonSSMContracts1.Request.DescribeInstancePatches) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstancePatchesResult
            func describeInstanceProperties(_ request: AmazonSSMContracts1.Request.DescribeInstanceProperties) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstancePropertiesResult
            func describeInventoryDeletions(_ request: AmazonSSMContracts1.Request.DescribeInventoryDeletions) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInventoryDeletionsResult
            func describeMaintenanceWindowExecutionTaskInvocations(
                _ request: AmazonSSMContracts1.Request.DescribeMaintenanceWindowExecutionTaskInvocations
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowExecutionTaskInvocationsResult
            func describeMaintenanceWindowExecutionTasks(
                _ request: AmazonSSMContracts1.Request.DescribeMaintenanceWindowExecutionTasks
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowExecutionTasksResult
            func describeMaintenanceWindowExecutions(
                _ request: AmazonSSMContracts1.Request.DescribeMaintenanceWindowExecutions
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowExecutionsResult
            func describeMaintenanceWindowSchedule(
                _ request: AmazonSSMContracts1.Request.DescribeMaintenanceWindowSchedule
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowScheduleResult
            func describeMaintenanceWindowTargets(
                _ request: AmazonSSMContracts1.Request.DescribeMaintenanceWindowTargets
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowTargetsResult
            func describeMaintenanceWindowTasks(
                _ request: AmazonSSMContracts1.Request.DescribeMaintenanceWindowTasks
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowTasksResult
            func describeMaintenanceWindows(_ request: AmazonSSMContracts1.Request.DescribeMaintenanceWindows) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowsResult
            func describeMaintenanceWindowsForTarget(
                _ request: AmazonSSMContracts1.Request.DescribeMaintenanceWindowsForTarget
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowsForTargetResult
            func describeOpsItems(_ request: AmazonSSMContracts1.Request.DescribeOpsItems) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeOpsItemsResponse
            func describeParameters(_ request: AmazonSSMContracts1.Request.DescribeParameters) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeParametersResult
            func describePatchBaselines(_ request: AmazonSSMContracts1.Request.DescribePatchBaselines) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribePatchBaselinesResult
            func describePatchGroupState(_ request: AmazonSSMContracts1.Request.DescribePatchGroupState) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribePatchGroupStateResult
            func describePatchGroups(_ request: AmazonSSMContracts1.Request.DescribePatchGroups) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribePatchGroupsResult
            func describePatchProperties(_ request: AmazonSSMContracts1.Request.DescribePatchProperties) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribePatchPropertiesResult
            func describeSessions(_ request: AmazonSSMContracts1.Request.DescribeSessions) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeSessionsResponse
            func disassociateOpsItemRelatedItem(_ request: AmazonSSMContracts1.Request.DisassociateOpsItemRelatedItem) async throws(Amazon.SSM.Failure)
            func getAccessToken(_ request: AmazonSSMContracts1.Request.GetAccessToken) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetAccessTokenResponse
            func getAutomationExecution(_ request: AmazonSSMContracts1.Request.GetAutomationExecution) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetAutomationExecutionResult
            func getCalendarState(_ request: AmazonSSMContracts1.Request.GetCalendarState) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetCalendarStateResponse
            func getCloudConnector(_ request: AmazonSSMContracts1.Request.GetCloudConnector) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetCloudConnectorResult
            func getCommandInvocation(_ request: AmazonSSMContracts1.Request.GetCommandInvocation) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetCommandInvocationResult
            func getConnectionStatus(_ request: AmazonSSMContracts1.Request.GetConnectionStatus) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetConnectionStatusResponse
            func getDefaultPatchBaseline(_ request: AmazonSSMContracts1.Request.GetDefaultPatchBaseline) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetDefaultPatchBaselineResult
            func getDeployablePatchSnapshotForInstance(
                _ request: AmazonSSMContracts1.Request.GetDeployablePatchSnapshotForInstance
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetDeployablePatchSnapshotForInstanceResult
            func getDocument(_ request: AmazonSSMContracts1.Request.GetDocument) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetDocumentResult
            func getExecutionPreview(_ request: AmazonSSMContracts1.Request.GetExecutionPreview) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetExecutionPreviewResponse
            func getInventory(_ request: AmazonSSMContracts1.Request.GetInventory) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetInventoryResult
            func getInventorySchema(_ request: AmazonSSMContracts1.Request.GetInventorySchema) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetInventorySchemaResult
            func getMaintenanceWindow(_ request: AmazonSSMContracts1.Request.GetMaintenanceWindow) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetMaintenanceWindowResult
            func getMaintenanceWindowExecution(_ request: AmazonSSMContracts1.Request.GetMaintenanceWindowExecution) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetMaintenanceWindowExecutionResult
            func getMaintenanceWindowExecutionTask(
                _ request: AmazonSSMContracts1.Request.GetMaintenanceWindowExecutionTask
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetMaintenanceWindowExecutionTaskResult
            func getMaintenanceWindowExecutionTaskInvocation(
                _ request: AmazonSSMContracts1.Request.GetMaintenanceWindowExecutionTaskInvocation
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetMaintenanceWindowExecutionTaskInvocationResult
            func getMaintenanceWindowTask(_ request: AmazonSSMContracts1.Request.GetMaintenanceWindowTask) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetMaintenanceWindowTaskResult
            func getOpsItem(_ request: AmazonSSMContracts1.Request.GetOpsItem) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetOpsItemResponse
            func getOpsMetadata(_ request: AmazonSSMContracts1.Request.GetOpsMetadata) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetOpsMetadataResult
            func getOpsSummary(_ request: AmazonSSMContracts1.Request.GetOpsSummary) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetOpsSummaryResult
            func getParameter(_ request: AmazonSSMContracts1.Request.GetParameter) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetParameterResult
            func getParameterHistory(_ request: AmazonSSMContracts1.Request.GetParameterHistory) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetParameterHistoryResult
            func getParameters(_ request: AmazonSSMContracts1.Request.GetParameters) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetParametersResult
            func getParametersByPath(_ request: AmazonSSMContracts1.Request.GetParametersByPath) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetParametersByPathResult
            func getPatchBaseline(_ request: AmazonSSMContracts1.Request.GetPatchBaseline) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetPatchBaselineResult
            func getPatchBaselineForPatchGroup(_ request: AmazonSSMContracts1.Request.GetPatchBaselineForPatchGroup) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetPatchBaselineForPatchGroupResult
            func getResourcePolicies(_ request: AmazonSSMContracts1.Request.GetResourcePolicies) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetResourcePoliciesResponse
            func getServiceSetting(_ request: AmazonSSMContracts1.Request.GetServiceSetting) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetServiceSettingResult
            func labelParameterVersion(_ request: AmazonSSMContracts1.Request.LabelParameterVersion) async throws(Amazon.SSM.Failure) -> Amazon.SSM.LabelParameterVersionResult
            func listAssociationVersions(_ request: AmazonSSMContracts1.Request.ListAssociationVersions) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListAssociationVersionsResult
            func listAssociations(_ request: AmazonSSMContracts1.Request.ListAssociations) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListAssociationsResult
            func listCloudConnectors(_ request: AmazonSSMContracts1.Request.ListCloudConnectors) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListCloudConnectorsResult
            func listCommandInvocations(_ request: AmazonSSMContracts1.Request.ListCommandInvocations) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListCommandInvocationsResult
            func listCommands(_ request: AmazonSSMContracts1.Request.ListCommands) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListCommandsResult
            func listComplianceItems(_ request: AmazonSSMContracts1.Request.ListComplianceItems) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListComplianceItemsResult
            func listComplianceSummaries(_ request: AmazonSSMContracts1.Request.ListComplianceSummaries) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListComplianceSummariesResult
            func listDocumentMetadataHistory(_ request: AmazonSSMContracts1.Request.ListDocumentMetadataHistory) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListDocumentMetadataHistoryResponse
            func listDocumentVersions(_ request: AmazonSSMContracts1.Request.ListDocumentVersions) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListDocumentVersionsResult
            func listDocuments(_ request: AmazonSSMContracts1.Request.ListDocuments) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListDocumentsResult
            func listInventoryEntries(_ request: AmazonSSMContracts1.Request.ListInventoryEntries) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListInventoryEntriesResult
            func listNodes(_ request: AmazonSSMContracts1.Request.ListNodes) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListNodesResult
            func listNodesSummary(_ request: AmazonSSMContracts1.Request.ListNodesSummary) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListNodesSummaryResult
            func listOpsItemEvents(_ request: AmazonSSMContracts1.Request.ListOpsItemEvents) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListOpsItemEventsResponse
            func listOpsItemRelatedItems(_ request: AmazonSSMContracts1.Request.ListOpsItemRelatedItems) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListOpsItemRelatedItemsResponse
            func listOpsMetadata(_ request: AmazonSSMContracts1.Request.ListOpsMetadata) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListOpsMetadataResult
            func listResourceComplianceSummaries(
                _ request: AmazonSSMContracts1.Request.ListResourceComplianceSummaries
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListResourceComplianceSummariesResult
            func listResourceDataSync(_ request: AmazonSSMContracts1.Request.ListResourceDataSync) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListResourceDataSyncResult
            func listTagsForResource(_ request: AmazonSSMContracts1.Request.ListTagsForResource) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListTagsForResourceResult
            func modifyDocumentPermission(_ request: AmazonSSMContracts1.Request.ModifyDocumentPermission) async throws(Amazon.SSM.Failure)
            func putComplianceItems(_ request: AmazonSSMContracts1.Request.PutComplianceItems) async throws(Amazon.SSM.Failure)
            func putInventory(_ request: AmazonSSMContracts1.Request.PutInventory) async throws(Amazon.SSM.Failure) -> Amazon.SSM.PutInventoryResult
            func putParameter(_ request: AmazonSSMContracts1.Request.PutParameter) async throws(Amazon.SSM.Failure) -> Amazon.SSM.PutParameterResult
            func putResourcePolicy(_ request: AmazonSSMContracts1.Request.PutResourcePolicy) async throws(Amazon.SSM.Failure) -> Amazon.SSM.PutResourcePolicyResponse
            func registerDefaultHostManagementConfiguration(
                _ request: AmazonSSMContracts1.Request.RegisterDefaultHostManagementConfiguration
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.RegisterDefaultHostManagementConfigurationResult
            func registerDefaultPatchBaseline(_ request: AmazonSSMContracts1.Request.RegisterDefaultPatchBaseline) async throws(Amazon.SSM.Failure) -> Amazon.SSM.RegisterDefaultPatchBaselineResult
            func registerPatchBaselineForPatchGroup(
                _ request: AmazonSSMContracts1.Request.RegisterPatchBaselineForPatchGroup
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.RegisterPatchBaselineForPatchGroupResult
            func registerTargetWithMaintenanceWindow(
                _ request: AmazonSSMContracts1.Request.RegisterTargetWithMaintenanceWindow
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.RegisterTargetWithMaintenanceWindowResult
            func registerTaskWithMaintenanceWindow(
                _ request: AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow
            ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.RegisterTaskWithMaintenanceWindowResult
            func removeTagsFromResource(_ request: AmazonSSMContracts1.Request.RemoveTagsFromResource) async throws(Amazon.SSM.Failure)
            func resetServiceSetting(_ request: AmazonSSMContracts1.Request.ResetServiceSetting) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ResetServiceSettingResult
            func resumeSession(_ request: AmazonSSMContracts1.Request.ResumeSession) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ResumeSessionResponse
            func sendAutomationSignal(_ request: AmazonSSMContracts1.Request.SendAutomationSignal) async throws(Amazon.SSM.Failure)
            func sendCommand(_ request: AmazonSSMContracts1.Request.SendCommand) async throws(Amazon.SSM.Failure) -> Amazon.SSM.SendCommandResult
            func startAccessRequest(_ request: AmazonSSMContracts1.Request.StartAccessRequest) async throws(Amazon.SSM.Failure) -> Amazon.SSM.StartAccessRequestResponse
            func startAssociationsOnce(_ request: AmazonSSMContracts1.Request.StartAssociationsOnce) async throws(Amazon.SSM.Failure)
            func startAutomationExecution(_ request: AmazonSSMContracts1.Request.StartAutomationExecution) async throws(Amazon.SSM.Failure) -> Amazon.SSM.StartAutomationExecutionResult
            func startChangeRequestExecution(_ request: AmazonSSMContracts1.Request.StartChangeRequestExecution) async throws(Amazon.SSM.Failure) -> Amazon.SSM.StartChangeRequestExecutionResult
            func startExecutionPreview(_ request: AmazonSSMContracts1.Request.StartExecutionPreview) async throws(Amazon.SSM.Failure) -> Amazon.SSM.StartExecutionPreviewResponse
            func startSession(_ request: AmazonSSMContracts1.Request.StartSession) async throws(Amazon.SSM.Failure) -> Amazon.SSM.StartSessionResponse
            func stopAutomationExecution(_ request: AmazonSSMContracts1.Request.StopAutomationExecution) async throws(Amazon.SSM.Failure)
            func terminateSession(_ request: AmazonSSMContracts1.Request.TerminateSession) async throws(Amazon.SSM.Failure) -> Amazon.SSM.TerminateSessionResponse
            func unlabelParameterVersion(_ request: AmazonSSMContracts1.Request.UnlabelParameterVersion) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UnlabelParameterVersionResult
            func updateAssociation(_ request: AmazonSSMContracts1.Request.UpdateAssociation) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateAssociationResult
            func updateAssociationStatus(_ request: AmazonSSMContracts1.Request.UpdateAssociationStatus) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateAssociationStatusResult
            func updateCloudConnector(_ request: AmazonSSMContracts1.Request.UpdateCloudConnector) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateCloudConnectorResult
            func updateDocument(_ request: AmazonSSMContracts1.Request.UpdateDocument) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateDocumentResult
            func updateDocumentDefaultVersion(_ request: AmazonSSMContracts1.Request.UpdateDocumentDefaultVersion) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateDocumentDefaultVersionResult
            func updateDocumentMetadata(_ request: AmazonSSMContracts1.Request.UpdateDocumentMetadata) async throws(Amazon.SSM.Failure)
            func updateMaintenanceWindow(_ request: AmazonSSMContracts1.Request.UpdateMaintenanceWindow) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateMaintenanceWindowResult
            func updateMaintenanceWindowTarget(_ request: AmazonSSMContracts1.Request.UpdateMaintenanceWindowTarget) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateMaintenanceWindowTargetResult
            func updateMaintenanceWindowTask(_ request: AmazonSSMContracts1.Request.UpdateMaintenanceWindowTask) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateMaintenanceWindowTaskResult
            func updateManagedInstanceRole(_ request: AmazonSSMContracts1.Request.UpdateManagedInstanceRole) async throws(Amazon.SSM.Failure)
            func updateOpsItem(_ request: AmazonSSMContracts1.Request.UpdateOpsItem) async throws(Amazon.SSM.Failure)
            func updateOpsMetadata(_ request: AmazonSSMContracts1.Request.UpdateOpsMetadata) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateOpsMetadataResult
            func updatePatchBaseline(_ request: AmazonSSMContracts1.Request.UpdatePatchBaseline) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdatePatchBaselineResult
            func updateResourceDataSync(_ request: AmazonSSMContracts1.Request.UpdateResourceDataSync) async throws(Amazon.SSM.Failure)
            func updateServiceSetting(_ request: AmazonSSMContracts1.Request.UpdateServiceSetting) async throws(Amazon.SSM.Failure)
            func validateCloudConnector(_ request: AmazonSSMContracts1.Request.ValidateCloudConnector) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ValidateCloudConnectorResult
        }
    }
}

extension AmazonSSMContracts.API: HTTP.Interface {}

extension AmazonSSMContracts.API.AddTagsToResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.AddTagsToResource"))
        HTTP.Body.json(AmazonSSMContracts1.Request.AddTagsToResource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.AssociateOpsItemRelatedItem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.AssociateOpsItemRelatedItem"))
        HTTP.Body.json(AmazonSSMContracts1.Request.AssociateOpsItemRelatedItem.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CancelCommand: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CancelCommand"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CancelCommand.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CancelMaintenanceWindowExecution: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CancelMaintenanceWindowExecution"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CancelMaintenanceWindowExecution.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CreateActivation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CreateActivation"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CreateActivation.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CreateAssociation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CreateAssociation"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CreateAssociation.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CreateAssociationBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CreateAssociationBatch"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CreateAssociationBatch.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CreateCloudConnector: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CreateCloudConnector"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CreateCloudConnector.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CreateDocument: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CreateDocument"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CreateDocument.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CreateMaintenanceWindow: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CreateMaintenanceWindow"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CreateMaintenanceWindow.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CreateOpsItem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CreateOpsItem"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CreateOpsItem.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CreateOpsMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CreateOpsMetadata"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CreateOpsMetadata.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CreatePatchBaseline: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CreatePatchBaseline"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CreatePatchBaseline.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.CreateResourceDataSync: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.CreateResourceDataSync"))
        HTTP.Body.json(AmazonSSMContracts1.Request.CreateResourceDataSync.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteActivation: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteActivation"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteActivation.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteAssociation: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteAssociation"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteAssociation.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteCloudConnector: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteCloudConnector"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteCloudConnector.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteDocument: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteDocument"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteDocument.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteInventory: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteInventory"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteInventory.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteMaintenanceWindow: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteMaintenanceWindow"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteMaintenanceWindow.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteOpsItem: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteOpsItem"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteOpsItem.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteOpsMetadata: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteOpsMetadata"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteOpsMetadata.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteParameter: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteParameter"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteParameter.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteParameters: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteParameters"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteParameters.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeletePatchBaseline: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeletePatchBaseline"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeletePatchBaseline.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteResourceDataSync: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteResourceDataSync"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteResourceDataSync.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeleteResourcePolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeleteResourcePolicy"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeleteResourcePolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeregisterDefaultHostManagementConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeregisterDefaultHostManagementConfiguration"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeregisterDefaultHostManagementConfiguration.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeregisterManagedInstance: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeregisterManagedInstance"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeregisterManagedInstance.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeregisterPatchBaselineForPatchGroup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeregisterPatchBaselineForPatchGroup"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeregisterPatchBaselineForPatchGroup.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeregisterTargetFromMaintenanceWindow: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeregisterTargetFromMaintenanceWindow"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeregisterTargetFromMaintenanceWindow.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DeregisterTaskFromMaintenanceWindow: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DeregisterTaskFromMaintenanceWindow"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DeregisterTaskFromMaintenanceWindow.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeActivations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeActivations"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeActivations.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeAssociation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeAssociation"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeAssociation.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeAssociationExecutionTargets: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeAssociationExecutionTargets"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeAssociationExecutionTargets.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeAssociationExecutions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeAssociationExecutions"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeAssociationExecutions.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeAutomationExecutions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeAutomationExecutions"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeAutomationExecutions.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeAutomationStepExecutions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeAutomationStepExecutions"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeAutomationStepExecutions.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeAvailablePatches: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeAvailablePatches"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeAvailablePatches.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeDocument: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeDocument"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeDocument.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeDocumentPermission: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeDocumentPermission"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeDocumentPermission.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeEffectiveInstanceAssociations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeEffectiveInstanceAssociations"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeEffectiveInstanceAssociations.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeEffectivePatchesForPatchBaseline: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeEffectivePatchesForPatchBaseline"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeEffectivePatchesForPatchBaseline.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeInstanceAssociationsStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeInstanceAssociationsStatus"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeInstanceAssociationsStatus.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeInstanceInformation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeInstanceInformation"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeInstanceInformation.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeInstancePatchStates: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeInstancePatchStates"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeInstancePatchStates.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeInstancePatchStatesForPatchGroup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeInstancePatchStatesForPatchGroup"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeInstancePatchStatesForPatchGroup.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeInstancePatches: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeInstancePatches"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeInstancePatches.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeInstanceProperties: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeInstanceProperties"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeInstanceProperties.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeInventoryDeletions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeInventoryDeletions"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeInventoryDeletions.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeMaintenanceWindowExecutionTaskInvocations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeMaintenanceWindowExecutionTaskInvocations"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeMaintenanceWindowExecutionTaskInvocations.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeMaintenanceWindowExecutionTasks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeMaintenanceWindowExecutionTasks"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeMaintenanceWindowExecutionTasks.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeMaintenanceWindowExecutions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeMaintenanceWindowExecutions"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeMaintenanceWindowExecutions.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeMaintenanceWindowSchedule: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeMaintenanceWindowSchedule"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeMaintenanceWindowSchedule.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeMaintenanceWindowTargets: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeMaintenanceWindowTargets"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeMaintenanceWindowTargets.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeMaintenanceWindowTasks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeMaintenanceWindowTasks"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeMaintenanceWindowTasks.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeMaintenanceWindows: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeMaintenanceWindows"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeMaintenanceWindows.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeMaintenanceWindowsForTarget: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeMaintenanceWindowsForTarget"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeMaintenanceWindowsForTarget.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeOpsItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeOpsItems"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeOpsItems.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeParameters: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeParameters"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeParameters.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribePatchBaselines: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribePatchBaselines"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribePatchBaselines.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribePatchGroupState: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribePatchGroupState"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribePatchGroupState.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribePatchGroups: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribePatchGroups"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribePatchGroups.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribePatchProperties: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribePatchProperties"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribePatchProperties.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DescribeSessions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DescribeSessions"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DescribeSessions.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.DisassociateOpsItemRelatedItem: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.DisassociateOpsItemRelatedItem"))
        HTTP.Body.json(AmazonSSMContracts1.Request.DisassociateOpsItemRelatedItem.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetAccessToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetAccessToken"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetAccessToken.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetAutomationExecution: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetAutomationExecution"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetAutomationExecution.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetCalendarState: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetCalendarState"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetCalendarState.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetCloudConnector: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetCloudConnector"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetCloudConnector.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetCommandInvocation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetCommandInvocation"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetCommandInvocation.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetConnectionStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetConnectionStatus"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetConnectionStatus.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetDefaultPatchBaseline: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetDefaultPatchBaseline"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetDefaultPatchBaseline.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetDeployablePatchSnapshotForInstance: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetDeployablePatchSnapshotForInstance"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetDeployablePatchSnapshotForInstance.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetDocument: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetDocument"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetDocument.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetExecutionPreview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetExecutionPreview"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetExecutionPreview.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetInventory: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetInventory"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetInventory.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetInventorySchema: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetInventorySchema"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetInventorySchema.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetMaintenanceWindow: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetMaintenanceWindow"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetMaintenanceWindow.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetMaintenanceWindowExecution: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetMaintenanceWindowExecution"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetMaintenanceWindowExecution.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetMaintenanceWindowExecutionTask: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetMaintenanceWindowExecutionTask"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetMaintenanceWindowExecutionTask.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetMaintenanceWindowExecutionTaskInvocation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetMaintenanceWindowExecutionTaskInvocation"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetMaintenanceWindowExecutionTaskInvocation.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetMaintenanceWindowTask: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetMaintenanceWindowTask"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetMaintenanceWindowTask.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetOpsItem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetOpsItem"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetOpsItem.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetOpsMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetOpsMetadata"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetOpsMetadata.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetOpsSummary: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetOpsSummary"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetOpsSummary.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetParameter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetParameter"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetParameter.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetParameterHistory: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetParameterHistory"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetParameterHistory.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetParameters: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetParameters"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetParameters.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetParametersByPath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetParametersByPath"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetParametersByPath.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetPatchBaseline: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetPatchBaseline"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetPatchBaseline.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetPatchBaselineForPatchGroup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetPatchBaselineForPatchGroup"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetPatchBaselineForPatchGroup.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetResourcePolicies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetResourcePolicies"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetResourcePolicies.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.GetServiceSetting: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.GetServiceSetting"))
        HTTP.Body.json(AmazonSSMContracts1.Request.GetServiceSetting.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.LabelParameterVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.LabelParameterVersion"))
        HTTP.Body.json(AmazonSSMContracts1.Request.LabelParameterVersion.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListAssociationVersions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListAssociationVersions"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListAssociationVersions.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListAssociations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListAssociations"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListAssociations.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListCloudConnectors: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListCloudConnectors"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListCloudConnectors.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListCommandInvocations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListCommandInvocations"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListCommandInvocations.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListCommands: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListCommands"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListCommands.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListComplianceItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListComplianceItems"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListComplianceItems.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListComplianceSummaries: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListComplianceSummaries"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListComplianceSummaries.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListDocumentMetadataHistory: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListDocumentMetadataHistory"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListDocumentMetadataHistory.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListDocumentVersions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListDocumentVersions"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListDocumentVersions.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListDocuments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListDocuments"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListDocuments.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListInventoryEntries: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListInventoryEntries"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListInventoryEntries.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListNodes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListNodes"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListNodes.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListNodesSummary: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListNodesSummary"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListNodesSummary.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListOpsItemEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListOpsItemEvents"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListOpsItemEvents.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListOpsItemRelatedItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListOpsItemRelatedItems"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListOpsItemRelatedItems.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListOpsMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListOpsMetadata"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListOpsMetadata.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListResourceComplianceSummaries: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListResourceComplianceSummaries"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListResourceComplianceSummaries.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListResourceDataSync: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListResourceDataSync"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListResourceDataSync.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ListTagsForResource: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ListTagsForResource"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ListTagsForResource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ModifyDocumentPermission: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ModifyDocumentPermission"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ModifyDocumentPermission.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.PutComplianceItems: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.PutComplianceItems"))
        HTTP.Body.json(AmazonSSMContracts1.Request.PutComplianceItems.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.PutInventory: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.PutInventory"))
        HTTP.Body.json(AmazonSSMContracts1.Request.PutInventory.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.PutParameter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.PutParameter"))
        HTTP.Body.json(AmazonSSMContracts1.Request.PutParameter.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.PutResourcePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.PutResourcePolicy"))
        HTTP.Body.json(AmazonSSMContracts1.Request.PutResourcePolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.RegisterDefaultHostManagementConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.RegisterDefaultHostManagementConfiguration"))
        HTTP.Body.json(AmazonSSMContracts1.Request.RegisterDefaultHostManagementConfiguration.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.RegisterDefaultPatchBaseline: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.RegisterDefaultPatchBaseline"))
        HTTP.Body.json(AmazonSSMContracts1.Request.RegisterDefaultPatchBaseline.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.RegisterPatchBaselineForPatchGroup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.RegisterPatchBaselineForPatchGroup"))
        HTTP.Body.json(AmazonSSMContracts1.Request.RegisterPatchBaselineForPatchGroup.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.RegisterTargetWithMaintenanceWindow: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.RegisterTargetWithMaintenanceWindow"))
        HTTP.Body.json(AmazonSSMContracts1.Request.RegisterTargetWithMaintenanceWindow.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.RegisterTaskWithMaintenanceWindow: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.RegisterTaskWithMaintenanceWindow"))
        HTTP.Body.json(AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.RemoveTagsFromResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.RemoveTagsFromResource"))
        HTTP.Body.json(AmazonSSMContracts1.Request.RemoveTagsFromResource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ResetServiceSetting: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ResetServiceSetting"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ResetServiceSetting.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ResumeSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ResumeSession"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ResumeSession.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.SendAutomationSignal: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.SendAutomationSignal"))
        HTTP.Body.json(AmazonSSMContracts1.Request.SendAutomationSignal.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.SendCommand: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.SendCommand"))
        HTTP.Body.json(AmazonSSMContracts1.Request.SendCommand.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.StartAccessRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.StartAccessRequest"))
        HTTP.Body.json(AmazonSSMContracts1.Request.StartAccessRequest.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.StartAssociationsOnce: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.StartAssociationsOnce"))
        HTTP.Body.json(AmazonSSMContracts1.Request.StartAssociationsOnce.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.StartAutomationExecution: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.StartAutomationExecution"))
        HTTP.Body.json(AmazonSSMContracts1.Request.StartAutomationExecution.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.StartChangeRequestExecution: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.StartChangeRequestExecution"))
        HTTP.Body.json(AmazonSSMContracts1.Request.StartChangeRequestExecution.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.StartExecutionPreview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.StartExecutionPreview"))
        HTTP.Body.json(AmazonSSMContracts1.Request.StartExecutionPreview.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.StartSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.StartSession"))
        HTTP.Body.json(AmazonSSMContracts1.Request.StartSession.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.StopAutomationExecution: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.StopAutomationExecution"))
        HTTP.Body.json(AmazonSSMContracts1.Request.StopAutomationExecution.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.TerminateSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.TerminateSession"))
        HTTP.Body.json(AmazonSSMContracts1.Request.TerminateSession.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UnlabelParameterVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UnlabelParameterVersion"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UnlabelParameterVersion.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateAssociation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateAssociation"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateAssociation.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateAssociationStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateAssociationStatus"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateAssociationStatus.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateCloudConnector: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateCloudConnector"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateCloudConnector.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateDocument: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateDocument"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateDocument.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateDocumentDefaultVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateDocumentDefaultVersion"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateDocumentDefaultVersion.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateDocumentMetadata: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateDocumentMetadata"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateDocumentMetadata.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateMaintenanceWindow: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateMaintenanceWindow"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateMaintenanceWindow.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateMaintenanceWindowTarget: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateMaintenanceWindowTarget"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateMaintenanceWindowTarget.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateMaintenanceWindowTask: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateMaintenanceWindowTask"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateMaintenanceWindowTask.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateManagedInstanceRole: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateManagedInstanceRole"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateManagedInstanceRole.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateOpsItem: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateOpsItem"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateOpsItem.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateOpsMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateOpsMetadata"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateOpsMetadata.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdatePatchBaseline: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdatePatchBaseline"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdatePatchBaseline.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateResourceDataSync: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateResourceDataSync"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateResourceDataSync.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.UpdateServiceSetting: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.UpdateServiceSetting"))
        HTTP.Body.json(AmazonSSMContracts1.Request.UpdateServiceSetting.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API.ValidateCloudConnector: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "AmazonSSM.ValidateCloudConnector"))
        HTTP.Body.json(AmazonSSMContracts1.Request.ValidateCloudConnector.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonSSMContracts.API {
    public typealias Request = AmazonSSMContracts1.Request
}
