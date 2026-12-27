#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SSM
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSSMContracts.API.AddTagsToResource.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.AddTagsToResource.route) }
            Self.record("AmazonSSMContracts.API.AssociateOpsItemRelatedItem.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.AssociateOpsItemRelatedItem.route) }
            Self.record("AmazonSSMContracts.API.CancelCommand.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CancelCommand.route) }
            Self.record("AmazonSSMContracts.API.CancelMaintenanceWindowExecution.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CancelMaintenanceWindowExecution.route) }
            Self.record("AmazonSSMContracts.API.CreateActivation.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CreateActivation.route) }
            Self.record("AmazonSSMContracts.API.CreateAssociation.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CreateAssociation.route) }
            Self.record("AmazonSSMContracts.API.CreateAssociationBatch.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CreateAssociationBatch.route) }
            Self.record("AmazonSSMContracts.API.CreateCloudConnector.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CreateCloudConnector.route) }
            Self.record("AmazonSSMContracts.API.CreateDocument.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CreateDocument.route) }
            Self.record("AmazonSSMContracts.API.CreateMaintenanceWindow.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CreateMaintenanceWindow.route) }
            Self.record("AmazonSSMContracts.API.CreateOpsItem.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CreateOpsItem.route) }
            Self.record("AmazonSSMContracts.API.CreateOpsMetadata.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CreateOpsMetadata.route) }
            Self.record("AmazonSSMContracts.API.CreatePatchBaseline.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CreatePatchBaseline.route) }
            Self.record("AmazonSSMContracts.API.CreateResourceDataSync.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.CreateResourceDataSync.route) }
            Self.record("AmazonSSMContracts.API.DeleteActivation.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteActivation.route) }
            Self.record("AmazonSSMContracts.API.DeleteAssociation.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteAssociation.route) }
            Self.record("AmazonSSMContracts.API.DeleteCloudConnector.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteCloudConnector.route) }
            Self.record("AmazonSSMContracts.API.DeleteDocument.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteDocument.route) }
            Self.record("AmazonSSMContracts.API.DeleteInventory.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteInventory.route) }
            Self.record("AmazonSSMContracts.API.DeleteMaintenanceWindow.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteMaintenanceWindow.route) }
            Self.record("AmazonSSMContracts.API.DeleteOpsItem.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteOpsItem.route) }
            Self.record("AmazonSSMContracts.API.DeleteOpsMetadata.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteOpsMetadata.route) }
            Self.record("AmazonSSMContracts.API.DeleteParameter.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteParameter.route) }
            Self.record("AmazonSSMContracts.API.DeleteParameters.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteParameters.route) }
            Self.record("AmazonSSMContracts.API.DeletePatchBaseline.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeletePatchBaseline.route) }
            Self.record("AmazonSSMContracts.API.DeleteResourceDataSync.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteResourceDataSync.route) }
            Self.record("AmazonSSMContracts.API.DeleteResourcePolicy.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeleteResourcePolicy.route) }
            Self.record("AmazonSSMContracts.API.DeregisterDefaultHostManagementConfiguration.route", expected: 1) {
                Benchmark.consume(AmazonSSMContracts.API.DeregisterDefaultHostManagementConfiguration.route)
            }
            Self.record("AmazonSSMContracts.API.DeregisterManagedInstance.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeregisterManagedInstance.route) }
            Self.record("AmazonSSMContracts.API.DeregisterPatchBaselineForPatchGroup.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeregisterPatchBaselineForPatchGroup.route) }
            Self.record("AmazonSSMContracts.API.DeregisterTargetFromMaintenanceWindow.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeregisterTargetFromMaintenanceWindow.route) }
            Self.record("AmazonSSMContracts.API.DeregisterTaskFromMaintenanceWindow.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DeregisterTaskFromMaintenanceWindow.route) }
            Self.record("AmazonSSMContracts.API.DescribeActivations.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeActivations.route) }
            Self.record("AmazonSSMContracts.API.DescribeAssociation.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeAssociation.route) }
            Self.record("AmazonSSMContracts.API.DescribeAssociationExecutionTargets.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeAssociationExecutionTargets.route) }
            Self.record("AmazonSSMContracts.API.DescribeAssociationExecutions.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeAssociationExecutions.route) }
            Self.record("AmazonSSMContracts.API.DescribeAutomationExecutions.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeAutomationExecutions.route) }
            Self.record("AmazonSSMContracts.API.DescribeAutomationStepExecutions.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeAutomationStepExecutions.route) }
            Self.record("AmazonSSMContracts.API.DescribeAvailablePatches.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeAvailablePatches.route) }
            Self.record("AmazonSSMContracts.API.DescribeDocument.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeDocument.route) }
            Self.record("AmazonSSMContracts.API.DescribeDocumentPermission.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeDocumentPermission.route) }
            Self.record("AmazonSSMContracts.API.DescribeEffectiveInstanceAssociations.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeEffectiveInstanceAssociations.route) }
            Self.record("AmazonSSMContracts.API.DescribeEffectivePatchesForPatchBaseline.route", expected: 1) {
                Benchmark.consume(AmazonSSMContracts.API.DescribeEffectivePatchesForPatchBaseline.route)
            }
            Self.record("AmazonSSMContracts.API.DescribeInstanceAssociationsStatus.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeInstanceAssociationsStatus.route) }
            Self.record("AmazonSSMContracts.API.DescribeInstanceInformation.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeInstanceInformation.route) }
            Self.record("AmazonSSMContracts.API.DescribeInstancePatchStates.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeInstancePatchStates.route) }
            Self.record("AmazonSSMContracts.API.DescribeInstancePatchStatesForPatchGroup.route", expected: 1) {
                Benchmark.consume(AmazonSSMContracts.API.DescribeInstancePatchStatesForPatchGroup.route)
            }
            Self.record("AmazonSSMContracts.API.DescribeInstancePatches.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeInstancePatches.route) }
            Self.record("AmazonSSMContracts.API.DescribeInstanceProperties.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeInstanceProperties.route) }
            Self.record("AmazonSSMContracts.API.DescribeInventoryDeletions.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeInventoryDeletions.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AmazonSSMContracts.API.DescribeMaintenanceWindowExecutionTaskInvocations.route", expected: 1) {
                Benchmark.consume(AmazonSSMContracts.API.DescribeMaintenanceWindowExecutionTaskInvocations.route)
            }
            Self.record("AmazonSSMContracts.API.DescribeMaintenanceWindowExecutionTasks.route", expected: 1) {
                Benchmark.consume(AmazonSSMContracts.API.DescribeMaintenanceWindowExecutionTasks.route)
            }
            Self.record("AmazonSSMContracts.API.DescribeMaintenanceWindowExecutions.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeMaintenanceWindowExecutions.route) }
            Self.record("AmazonSSMContracts.API.DescribeMaintenanceWindowSchedule.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeMaintenanceWindowSchedule.route) }
            Self.record("AmazonSSMContracts.API.DescribeMaintenanceWindowTargets.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeMaintenanceWindowTargets.route) }
            Self.record("AmazonSSMContracts.API.DescribeMaintenanceWindowTasks.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeMaintenanceWindowTasks.route) }
            Self.record("AmazonSSMContracts.API.DescribeMaintenanceWindows.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeMaintenanceWindows.route) }
            Self.record("AmazonSSMContracts.API.DescribeMaintenanceWindowsForTarget.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeMaintenanceWindowsForTarget.route) }
            Self.record("AmazonSSMContracts.API.DescribeOpsItems.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeOpsItems.route) }
            Self.record("AmazonSSMContracts.API.DescribeParameters.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeParameters.route) }
            Self.record("AmazonSSMContracts.API.DescribePatchBaselines.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribePatchBaselines.route) }
            Self.record("AmazonSSMContracts.API.DescribePatchGroupState.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribePatchGroupState.route) }
            Self.record("AmazonSSMContracts.API.DescribePatchGroups.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribePatchGroups.route) }
            Self.record("AmazonSSMContracts.API.DescribePatchProperties.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribePatchProperties.route) }
            Self.record("AmazonSSMContracts.API.DescribeSessions.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DescribeSessions.route) }
            Self.record("AmazonSSMContracts.API.DisassociateOpsItemRelatedItem.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.DisassociateOpsItemRelatedItem.route) }
            Self.record("AmazonSSMContracts.API.GetAccessToken.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetAccessToken.route) }
            Self.record("AmazonSSMContracts.API.GetAutomationExecution.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetAutomationExecution.route) }
            Self.record("AmazonSSMContracts.API.GetCalendarState.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetCalendarState.route) }
            Self.record("AmazonSSMContracts.API.GetCloudConnector.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetCloudConnector.route) }
            Self.record("AmazonSSMContracts.API.GetCommandInvocation.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetCommandInvocation.route) }
            Self.record("AmazonSSMContracts.API.GetConnectionStatus.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetConnectionStatus.route) }
            Self.record("AmazonSSMContracts.API.GetDefaultPatchBaseline.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetDefaultPatchBaseline.route) }
            Self.record("AmazonSSMContracts.API.GetDeployablePatchSnapshotForInstance.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetDeployablePatchSnapshotForInstance.route) }
            Self.record("AmazonSSMContracts.API.GetDocument.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetDocument.route) }
            Self.record("AmazonSSMContracts.API.GetExecutionPreview.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetExecutionPreview.route) }
            Self.record("AmazonSSMContracts.API.GetInventory.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetInventory.route) }
            Self.record("AmazonSSMContracts.API.GetInventorySchema.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetInventorySchema.route) }
            Self.record("AmazonSSMContracts.API.GetMaintenanceWindow.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetMaintenanceWindow.route) }
            Self.record("AmazonSSMContracts.API.GetMaintenanceWindowExecution.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetMaintenanceWindowExecution.route) }
            Self.record("AmazonSSMContracts.API.GetMaintenanceWindowExecutionTask.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetMaintenanceWindowExecutionTask.route) }
            Self.record("AmazonSSMContracts.API.GetMaintenanceWindowExecutionTaskInvocation.route", expected: 1) {
                Benchmark.consume(AmazonSSMContracts.API.GetMaintenanceWindowExecutionTaskInvocation.route)
            }
            Self.record("AmazonSSMContracts.API.GetMaintenanceWindowTask.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetMaintenanceWindowTask.route) }
            Self.record("AmazonSSMContracts.API.GetOpsItem.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetOpsItem.route) }
            Self.record("AmazonSSMContracts.API.GetOpsMetadata.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetOpsMetadata.route) }
            Self.record("AmazonSSMContracts.API.GetOpsSummary.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetOpsSummary.route) }
            Self.record("AmazonSSMContracts.API.GetParameter.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetParameter.route) }
            Self.record("AmazonSSMContracts.API.GetParameterHistory.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetParameterHistory.route) }
            Self.record("AmazonSSMContracts.API.GetParameters.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetParameters.route) }
            Self.record("AmazonSSMContracts.API.GetParametersByPath.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetParametersByPath.route) }
            Self.record("AmazonSSMContracts.API.GetPatchBaseline.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetPatchBaseline.route) }
            Self.record("AmazonSSMContracts.API.GetPatchBaselineForPatchGroup.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetPatchBaselineForPatchGroup.route) }
            Self.record("AmazonSSMContracts.API.GetResourcePolicies.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetResourcePolicies.route) }
            Self.record("AmazonSSMContracts.API.GetServiceSetting.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.GetServiceSetting.route) }
            Self.record("AmazonSSMContracts.API.LabelParameterVersion.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.LabelParameterVersion.route) }
            Self.record("AmazonSSMContracts.API.ListAssociationVersions.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListAssociationVersions.route) }
            Self.record("AmazonSSMContracts.API.ListAssociations.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListAssociations.route) }
            Self.record("AmazonSSMContracts.API.ListCloudConnectors.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListCloudConnectors.route) }
            Self.record("AmazonSSMContracts.API.ListCommandInvocations.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListCommandInvocations.route) }
            Self.record("AmazonSSMContracts.API.ListCommands.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListCommands.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("AmazonSSMContracts.API.ListComplianceItems.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListComplianceItems.route) }
            Self.record("AmazonSSMContracts.API.ListComplianceSummaries.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListComplianceSummaries.route) }
            Self.record("AmazonSSMContracts.API.ListDocumentMetadataHistory.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListDocumentMetadataHistory.route) }
            Self.record("AmazonSSMContracts.API.ListDocumentVersions.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListDocumentVersions.route) }
            Self.record("AmazonSSMContracts.API.ListDocuments.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListDocuments.route) }
            Self.record("AmazonSSMContracts.API.ListInventoryEntries.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListInventoryEntries.route) }
            Self.record("AmazonSSMContracts.API.ListNodes.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListNodes.route) }
            Self.record("AmazonSSMContracts.API.ListNodesSummary.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListNodesSummary.route) }
            Self.record("AmazonSSMContracts.API.ListOpsItemEvents.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListOpsItemEvents.route) }
            Self.record("AmazonSSMContracts.API.ListOpsItemRelatedItems.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListOpsItemRelatedItems.route) }
            Self.record("AmazonSSMContracts.API.ListOpsMetadata.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListOpsMetadata.route) }
            Self.record("AmazonSSMContracts.API.ListResourceComplianceSummaries.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListResourceComplianceSummaries.route) }
            Self.record("AmazonSSMContracts.API.ListResourceDataSync.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListResourceDataSync.route) }
            Self.record("AmazonSSMContracts.API.ListTagsForResource.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ListTagsForResource.route) }
            Self.record("AmazonSSMContracts.API.ModifyDocumentPermission.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ModifyDocumentPermission.route) }
            Self.record("AmazonSSMContracts.API.PutComplianceItems.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.PutComplianceItems.route) }
            Self.record("AmazonSSMContracts.API.PutInventory.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.PutInventory.route) }
            Self.record("AmazonSSMContracts.API.PutParameter.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.PutParameter.route) }
            Self.record("AmazonSSMContracts.API.PutResourcePolicy.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.PutResourcePolicy.route) }
            Self.record("AmazonSSMContracts.API.RegisterDefaultHostManagementConfiguration.route", expected: 1) {
                Benchmark.consume(AmazonSSMContracts.API.RegisterDefaultHostManagementConfiguration.route)
            }
            Self.record("AmazonSSMContracts.API.RegisterDefaultPatchBaseline.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.RegisterDefaultPatchBaseline.route) }
            Self.record("AmazonSSMContracts.API.RegisterPatchBaselineForPatchGroup.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.RegisterPatchBaselineForPatchGroup.route) }
            Self.record("AmazonSSMContracts.API.RegisterTargetWithMaintenanceWindow.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.RegisterTargetWithMaintenanceWindow.route) }
            Self.record("AmazonSSMContracts.API.RegisterTaskWithMaintenanceWindow.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.RegisterTaskWithMaintenanceWindow.route) }
            Self.record("AmazonSSMContracts.API.RemoveTagsFromResource.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.RemoveTagsFromResource.route) }
            Self.record("AmazonSSMContracts.API.ResetServiceSetting.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ResetServiceSetting.route) }
            Self.record("AmazonSSMContracts.API.ResumeSession.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ResumeSession.route) }
            Self.record("AmazonSSMContracts.API.SendAutomationSignal.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.SendAutomationSignal.route) }
            Self.record("AmazonSSMContracts.API.SendCommand.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.SendCommand.route) }
            Self.record("AmazonSSMContracts.API.StartAccessRequest.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.StartAccessRequest.route) }
            Self.record("AmazonSSMContracts.API.StartAssociationsOnce.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.StartAssociationsOnce.route) }
            Self.record("AmazonSSMContracts.API.StartAutomationExecution.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.StartAutomationExecution.route) }
            Self.record("AmazonSSMContracts.API.StartChangeRequestExecution.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.StartChangeRequestExecution.route) }
            Self.record("AmazonSSMContracts.API.StartExecutionPreview.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.StartExecutionPreview.route) }
            Self.record("AmazonSSMContracts.API.StartSession.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.StartSession.route) }
            Self.record("AmazonSSMContracts.API.StopAutomationExecution.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.StopAutomationExecution.route) }
            Self.record("AmazonSSMContracts.API.TerminateSession.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.TerminateSession.route) }
            Self.record("AmazonSSMContracts.API.UnlabelParameterVersion.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UnlabelParameterVersion.route) }
            Self.record("AmazonSSMContracts.API.UpdateAssociation.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateAssociation.route) }
            Self.record("AmazonSSMContracts.API.UpdateAssociationStatus.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateAssociationStatus.route) }
            Self.record("AmazonSSMContracts.API.UpdateCloudConnector.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateCloudConnector.route) }
            Self.record("AmazonSSMContracts.API.UpdateDocument.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateDocument.route) }
            Self.record("AmazonSSMContracts.API.UpdateDocumentDefaultVersion.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateDocumentDefaultVersion.route) }
            Self.record("AmazonSSMContracts.API.UpdateDocumentMetadata.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateDocumentMetadata.route) }
            Self.record("AmazonSSMContracts.API.UpdateMaintenanceWindow.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateMaintenanceWindow.route) }
            Self.record("AmazonSSMContracts.API.UpdateMaintenanceWindowTarget.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateMaintenanceWindowTarget.route) }
            Self.record("AmazonSSMContracts.API.UpdateMaintenanceWindowTask.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateMaintenanceWindowTask.route) }
            Self.record("AmazonSSMContracts.API.UpdateManagedInstanceRole.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateManagedInstanceRole.route) }
            Self.record("AmazonSSMContracts.API.UpdateOpsItem.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateOpsItem.route) }
            Self.record("AmazonSSMContracts.API.UpdateOpsMetadata.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateOpsMetadata.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("AmazonSSMContracts.API.UpdatePatchBaseline.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdatePatchBaseline.route) }
            Self.record("AmazonSSMContracts.API.UpdateResourceDataSync.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateResourceDataSync.route) }
            Self.record("AmazonSSMContracts.API.UpdateServiceSetting.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.UpdateServiceSetting.route) }
            Self.record("AmazonSSMContracts.API.ValidateCloudConnector.route", expected: 1) { Benchmark.consume(AmazonSSMContracts.API.ValidateCloudConnector.route) }
        }
    }
#endif
