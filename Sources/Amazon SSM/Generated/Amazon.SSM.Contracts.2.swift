public import Amazon_SSM_Contracts_1
public import Amazon_SSM_Types

extension Amazon.SSM {
    public struct Path: Sendable {
        package let contract: AmazonSSMContracts.API

        public init(_ api: AmazonSSMContracts.API) { contract = api }
    }
}

extension Amazon.SSM.Path {
    public func addTagsToResource(resourceType: AmazonSSMContracts1.Request.AddTagsToResource.ResourceType, resourceId: String, tags: [Amazon.SSM.Tag]) async throws(Amazon.SSM.Failure) {
        try await self.contract.addTagsToResource(AmazonSSMContracts1.Request.AddTagsToResource(resourceType: resourceType, resourceId: resourceId, tags: tags))
    }

    public func associateOpsItemRelatedItem(
        opsItemId: String,
        associationType: String,
        resourceType: String,
        resourceUri: String
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.AssociateOpsItemRelatedItemResponse {
        try await self.contract.associateOpsItemRelatedItem(
            AmazonSSMContracts1.Request.AssociateOpsItemRelatedItem(opsItemId: opsItemId, associationType: associationType, resourceType: resourceType, resourceUri: resourceUri)
        )
    }

    public func cancelCommand(commandId: String, instanceIds: [String]? = nil) async throws(Amazon.SSM.Failure) {
        try await self.contract.cancelCommand(AmazonSSMContracts1.Request.CancelCommand(commandId: commandId, instanceIds: instanceIds))
    }

    public func cancelMaintenanceWindowExecution(windowExecutionId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CancelMaintenanceWindowExecutionResult {
        try await self.contract.cancelMaintenanceWindowExecution(AmazonSSMContracts1.Request.CancelMaintenanceWindowExecution(windowExecutionId: windowExecutionId))
    }

    public func createActivation(
        iamRole: String,
        description: String? = nil,
        defaultInstanceName: String? = nil,
        registrationLimit: Int32? = nil,
        expirationDate: Double? = nil,
        tags: [Amazon.SSM.Tag]? = nil,
        registrationMetadata: [Amazon.SSM.RegistrationMetadataItem]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateActivationResult {
        try await self.contract.createActivation(
            AmazonSSMContracts1.Request.CreateActivation(
                iamRole: iamRole,
                description: description,
                defaultInstanceName: defaultInstanceName,
                registrationLimit: registrationLimit,
                expirationDate: expirationDate,
                tags: tags,
                registrationMetadata: registrationMetadata
            )
        )
    }

    public func createAssociation(
        name: String,
        documentVersion: String? = nil,
        instanceId: String? = nil,
        parameters: [String: [String]]? = nil,
        targets: [Amazon.SSM.Target]? = nil,
        scheduleExpression: String? = nil,
        outputLocation: Amazon.SSM.InstanceAssociationOutputLocation? = nil,
        associationName: String? = nil,
        automationTargetParameterName: String? = nil,
        maxErrors: String? = nil,
        maxConcurrency: String? = nil,
        complianceSeverity: AmazonSSMContracts1.Request.CreateAssociation.ComplianceSeverity? = nil,
        syncCompliance: AmazonSSMContracts1.Request.CreateAssociation.SyncCompliance? = nil,
        applyOnlyAtCronInterval: Bool? = nil,
        calendarNames: [String]? = nil,
        targetLocations: [Amazon.SSM.TargetLocation]? = nil,
        scheduleOffset: Int32? = nil,
        duration: Int32? = nil,
        targetMaps: [[String: [String]]]? = nil,
        tags: [Amazon.SSM.Tag]? = nil,
        alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil,
        associationDispatchAssumeRole: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateAssociationResult {
        try await self.contract.createAssociation(
            AmazonSSMContracts1.Request.CreateAssociation(
                name: name,
                documentVersion: documentVersion,
                instanceId: instanceId,
                parameters: parameters,
                targets: targets,
                scheduleExpression: scheduleExpression,
                outputLocation: outputLocation,
                associationName: associationName,
                automationTargetParameterName: automationTargetParameterName,
                maxErrors: maxErrors,
                maxConcurrency: maxConcurrency,
                complianceSeverity: complianceSeverity,
                syncCompliance: syncCompliance,
                applyOnlyAtCronInterval: applyOnlyAtCronInterval,
                calendarNames: calendarNames,
                targetLocations: targetLocations,
                scheduleOffset: scheduleOffset,
                duration: duration,
                targetMaps: targetMaps,
                tags: tags,
                alarmConfiguration: alarmConfiguration,
                associationDispatchAssumeRole: associationDispatchAssumeRole
            )
        )
    }

    public func createAssociationBatch(
        entries: [Amazon.SSM.CreateAssociationBatchRequestEntry],
        associationDispatchAssumeRole: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateAssociationBatchResult {
        try await self.contract.createAssociationBatch(AmazonSSMContracts1.Request.CreateAssociationBatch(entries: entries, associationDispatchAssumeRole: associationDispatchAssumeRole))
    }

    public func createCloudConnector(
        displayName: String,
        roleArn: String,
        configuration: Amazon.SSM.CloudConnectorConfiguration,
        description: String? = nil,
        configConnectorArn: String? = nil,
        tags: [Amazon.SSM.Tag]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateCloudConnectorResult {
        try await self.contract.createCloudConnector(
            AmazonSSMContracts1.Request.CreateCloudConnector(
                displayName: displayName,
                roleArn: roleArn,
                configuration: configuration,
                description: description,
                configConnectorArn: configConnectorArn,
                tags: tags
            )
        )
    }

    public func createDocument(
        content: String,
        name: String,
        requires: [Amazon.SSM.DocumentRequires]? = nil,
        attachments: [Amazon.SSM.AttachmentsSource]? = nil,
        displayName: String? = nil,
        versionName: String? = nil,
        documentType: AmazonSSMContracts1.Request.CreateDocument.DocumentType? = nil,
        documentFormat: AmazonSSMContracts1.Request.CreateDocument.DocumentFormat? = nil,
        targetType: String? = nil,
        tags: [Amazon.SSM.Tag]? = nil,
        cloudProviders: [AmazonSSMContracts1.Request.CreateDocument.CloudProviders]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateDocumentResult {
        try await self.contract.createDocument(
            AmazonSSMContracts1.Request.CreateDocument(
                content: content,
                name: name,
                requires: requires,
                attachments: attachments,
                displayName: displayName,
                versionName: versionName,
                documentType: documentType,
                documentFormat: documentFormat,
                targetType: targetType,
                tags: tags,
                cloudProviders: cloudProviders
            )
        )
    }

    public func createMaintenanceWindow(
        name: String,
        schedule: String,
        duration: Int32,
        cutoff: Int32,
        allowUnassociatedTargets: Bool,
        description: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        scheduleTimezone: String? = nil,
        scheduleOffset: Int32? = nil,
        clientToken: String? = nil,
        tags: [Amazon.SSM.Tag]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateMaintenanceWindowResult {
        try await self.contract.createMaintenanceWindow(
            AmazonSSMContracts1.Request.CreateMaintenanceWindow(
                name: name,
                schedule: schedule,
                duration: duration,
                cutoff: cutoff,
                allowUnassociatedTargets: allowUnassociatedTargets,
                description: description,
                startDate: startDate,
                endDate: endDate,
                scheduleTimezone: scheduleTimezone,
                scheduleOffset: scheduleOffset,
                clientToken: clientToken,
                tags: tags
            )
        )
    }

    public func createOpsItem(
        description: String,
        source: String,
        title: String,
        opsItemType: String? = nil,
        operationalData: [String: Amazon.SSM.OpsItemDataValue]? = nil,
        notifications: [Amazon.SSM.OpsItemNotification]? = nil,
        priority: Int32? = nil,
        relatedOpsItems: [Amazon.SSM.RelatedOpsItem]? = nil,
        tags: [Amazon.SSM.Tag]? = nil,
        category: String? = nil,
        severity: String? = nil,
        actualStartTime: Double? = nil,
        actualEndTime: Double? = nil,
        plannedStartTime: Double? = nil,
        plannedEndTime: Double? = nil,
        accountId: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateOpsItemResponse {
        try await self.contract.createOpsItem(
            AmazonSSMContracts1.Request.CreateOpsItem(
                description: description,
                source: source,
                title: title,
                opsItemType: opsItemType,
                operationalData: operationalData,
                notifications: notifications,
                priority: priority,
                relatedOpsItems: relatedOpsItems,
                tags: tags,
                category: category,
                severity: severity,
                actualStartTime: actualStartTime,
                actualEndTime: actualEndTime,
                plannedStartTime: plannedStartTime,
                plannedEndTime: plannedEndTime,
                accountId: accountId
            )
        )
    }

    public func createOpsMetadata(
        resourceId: String,
        metadata: [String: Amazon.SSM.MetadataValue]? = nil,
        tags: [Amazon.SSM.Tag]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreateOpsMetadataResult {
        try await self.contract.createOpsMetadata(AmazonSSMContracts1.Request.CreateOpsMetadata(resourceId: resourceId, metadata: metadata, tags: tags))
    }

    public func createPatchBaseline(
        name: String,
        operatingSystem: AmazonSSMContracts1.Request.CreatePatchBaseline.OperatingSystem? = nil,
        globalFilters: Amazon.SSM.PatchFilterGroup? = nil,
        approvalRules: Amazon.SSM.PatchRuleGroup? = nil,
        approvedPatches: [String]? = nil,
        approvedPatchesComplianceLevel: AmazonSSMContracts1.Request.CreatePatchBaseline.ApprovedPatchesComplianceLevel? = nil,
        approvedPatchesEnableNonSecurity: Bool? = nil,
        rejectedPatches: [String]? = nil,
        rejectedPatchesAction: AmazonSSMContracts1.Request.CreatePatchBaseline.RejectedPatchesAction? = nil,
        description: String? = nil,
        sources: [Amazon.SSM.PatchSource]? = nil,
        availableSecurityUpdatesComplianceStatus: AmazonSSMContracts1.Request.CreatePatchBaseline.AvailableSecurityUpdatesComplianceStatus? = nil,
        clientToken: String? = nil,
        tags: [Amazon.SSM.Tag]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.CreatePatchBaselineResult {
        try await self.contract.createPatchBaseline(
            AmazonSSMContracts1.Request.CreatePatchBaseline(
                name: name,
                operatingSystem: operatingSystem,
                globalFilters: globalFilters,
                approvalRules: approvalRules,
                approvedPatches: approvedPatches,
                approvedPatchesComplianceLevel: approvedPatchesComplianceLevel,
                approvedPatchesEnableNonSecurity: approvedPatchesEnableNonSecurity,
                rejectedPatches: rejectedPatches,
                rejectedPatchesAction: rejectedPatchesAction,
                description: description,
                sources: sources,
                availableSecurityUpdatesComplianceStatus: availableSecurityUpdatesComplianceStatus,
                clientToken: clientToken,
                tags: tags
            )
        )
    }

    public func createResourceDataSync(
        syncName: String,
        s3Destination: Amazon.SSM.ResourceDataSyncS3Destination? = nil,
        syncType: String? = nil,
        syncSource: Amazon.SSM.ResourceDataSyncSource? = nil
    ) async throws(Amazon.SSM.Failure) {
        try await self.contract.createResourceDataSync(AmazonSSMContracts1.Request.CreateResourceDataSync(syncName: syncName, s3Destination: s3Destination, syncType: syncType, syncSource: syncSource))
    }

    public func deleteActivation(activationId: String) async throws(Amazon.SSM.Failure) {
        try await self.contract.deleteActivation(AmazonSSMContracts1.Request.DeleteActivation(activationId: activationId))
    }

    public func deleteAssociation(name: String? = nil, instanceId: String? = nil, associationId: String? = nil) async throws(Amazon.SSM.Failure) {
        try await self.contract.deleteAssociation(AmazonSSMContracts1.Request.DeleteAssociation(name: name, instanceId: instanceId, associationId: associationId))
    }

    public func deleteCloudConnector(cloudConnectorId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeleteCloudConnectorResult {
        try await self.contract.deleteCloudConnector(AmazonSSMContracts1.Request.DeleteCloudConnector(cloudConnectorId: cloudConnectorId))
    }

    public func deleteDocument(name: String, documentVersion: String? = nil, versionName: String? = nil, force: Bool? = nil) async throws(Amazon.SSM.Failure) {
        try await self.contract.deleteDocument(AmazonSSMContracts1.Request.DeleteDocument(name: name, documentVersion: documentVersion, versionName: versionName, force: force))
    }

    public func deleteInventory(
        typeName: String,
        schemaDeleteOption: AmazonSSMContracts1.Request.DeleteInventory.SchemaDeleteOption? = nil,
        dryRun: Bool? = nil,
        clientToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeleteInventoryResult {
        try await self.contract.deleteInventory(AmazonSSMContracts1.Request.DeleteInventory(typeName: typeName, schemaDeleteOption: schemaDeleteOption, dryRun: dryRun, clientToken: clientToken))
    }

    public func deleteMaintenanceWindow(windowId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeleteMaintenanceWindowResult {
        try await self.contract.deleteMaintenanceWindow(AmazonSSMContracts1.Request.DeleteMaintenanceWindow(windowId: windowId))
    }

    public func deleteOpsItem(opsItemId: String) async throws(Amazon.SSM.Failure) { try await self.contract.deleteOpsItem(AmazonSSMContracts1.Request.DeleteOpsItem(opsItemId: opsItemId)) }

    public func deleteOpsMetadata(opsMetadataArn: String) async throws(Amazon.SSM.Failure) {
        try await self.contract.deleteOpsMetadata(AmazonSSMContracts1.Request.DeleteOpsMetadata(opsMetadataArn: opsMetadataArn))
    }

    public func deleteParameter(name: String) async throws(Amazon.SSM.Failure) { try await self.contract.deleteParameter(AmazonSSMContracts1.Request.DeleteParameter(name: name)) }

    public func deleteParameters(names: [String]) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeleteParametersResult {
        try await self.contract.deleteParameters(AmazonSSMContracts1.Request.DeleteParameters(names: names))
    }

    public func deletePatchBaseline(baselineId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeletePatchBaselineResult {
        try await self.contract.deletePatchBaseline(AmazonSSMContracts1.Request.DeletePatchBaseline(baselineId: baselineId))
    }

    public func deleteResourceDataSync(syncName: String, syncType: String? = nil) async throws(Amazon.SSM.Failure) {
        try await self.contract.deleteResourceDataSync(AmazonSSMContracts1.Request.DeleteResourceDataSync(syncName: syncName, syncType: syncType))
    }

    public func deleteResourcePolicy(
        resourceArn: String,
        policyId: String,
        policyHash: String,
        deletionMode: AmazonSSMContracts1.Request.DeleteResourcePolicy.DeletionMode? = nil
    ) async throws(Amazon.SSM.Failure) {
        try await self.contract.deleteResourcePolicy(AmazonSSMContracts1.Request.DeleteResourcePolicy(resourceArn: resourceArn, policyId: policyId, policyHash: policyHash, deletionMode: deletionMode))
    }

    public func deregisterDefaultHostManagementConfiguration() async throws(Amazon.SSM.Failure) {
        try await self.contract.deregisterDefaultHostManagementConfiguration(AmazonSSMContracts1.Request.DeregisterDefaultHostManagementConfiguration())
    }

    public func deregisterManagedInstance(instanceId: String) async throws(Amazon.SSM.Failure) {
        try await self.contract.deregisterManagedInstance(AmazonSSMContracts1.Request.DeregisterManagedInstance(instanceId: instanceId))
    }

    public func deregisterPatchBaselineForPatchGroup(baselineId: String, patchGroup: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeregisterPatchBaselineForPatchGroupResult {
        try await self.contract.deregisterPatchBaselineForPatchGroup(AmazonSSMContracts1.Request.DeregisterPatchBaselineForPatchGroup(baselineId: baselineId, patchGroup: patchGroup))
    }

    public func deregisterTargetFromMaintenanceWindow(
        windowId: String,
        windowTargetId: String,
        safe: Bool? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeregisterTargetFromMaintenanceWindowResult {
        try await self.contract.deregisterTargetFromMaintenanceWindow(AmazonSSMContracts1.Request.DeregisterTargetFromMaintenanceWindow(windowId: windowId, windowTargetId: windowTargetId, safe: safe))
    }

    public func deregisterTaskFromMaintenanceWindow(windowId: String, windowTaskId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DeregisterTaskFromMaintenanceWindowResult {
        try await self.contract.deregisterTaskFromMaintenanceWindow(AmazonSSMContracts1.Request.DeregisterTaskFromMaintenanceWindow(windowId: windowId, windowTaskId: windowTaskId))
    }

    public func describeActivations(
        filters: [Amazon.SSM.DescribeActivationsFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeActivationsResult {
        try await self.contract.describeActivations(AmazonSSMContracts1.Request.DescribeActivations(filters: filters, maxResults: maxResults, nextToken: nextToken))
    }

    public func describeAssociation(
        name: String? = nil,
        instanceId: String? = nil,
        associationId: String? = nil,
        associationVersion: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAssociationResult {
        try await self.contract.describeAssociation(
            AmazonSSMContracts1.Request.DescribeAssociation(name: name, instanceId: instanceId, associationId: associationId, associationVersion: associationVersion)
        )
    }

    public func describeAssociationExecutionTargets(
        associationId: String,
        executionId: String,
        filters: [Amazon.SSM.AssociationExecutionTargetsFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAssociationExecutionTargetsResult {
        try await self.contract.describeAssociationExecutionTargets(
            AmazonSSMContracts1.Request.DescribeAssociationExecutionTargets(associationId: associationId, executionId: executionId, filters: filters, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeAssociationExecutions(
        associationId: String,
        filters: [Amazon.SSM.AssociationExecutionFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAssociationExecutionsResult {
        try await self.contract.describeAssociationExecutions(
            AmazonSSMContracts1.Request.DescribeAssociationExecutions(associationId: associationId, filters: filters, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeAutomationExecutions(
        filters: [Amazon.SSM.AutomationExecutionFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAutomationExecutionsResult {
        try await self.contract.describeAutomationExecutions(AmazonSSMContracts1.Request.DescribeAutomationExecutions(filters: filters, maxResults: maxResults, nextToken: nextToken))
    }

    public func describeAutomationStepExecutions(
        automationExecutionId: String,
        filters: [Amazon.SSM.StepExecutionFilter]? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil,
        reverseOrder: Bool? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAutomationStepExecutionsResult {
        try await self.contract.describeAutomationStepExecutions(
            AmazonSSMContracts1.Request.DescribeAutomationStepExecutions(
                automationExecutionId: automationExecutionId,
                filters: filters,
                nextToken: nextToken,
                maxResults: maxResults,
                reverseOrder: reverseOrder
            )
        )
    }

    public func describeAvailablePatches(
        filters: [Amazon.SSM.PatchOrchestratorFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeAvailablePatchesResult {
        try await self.contract.describeAvailablePatches(AmazonSSMContracts1.Request.DescribeAvailablePatches(filters: filters, maxResults: maxResults, nextToken: nextToken))
    }

    public func describeDocument(name: String, documentVersion: String? = nil, versionName: String? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeDocumentResult {
        try await self.contract.describeDocument(AmazonSSMContracts1.Request.DescribeDocument(name: name, documentVersion: documentVersion, versionName: versionName))
    }

    public func describeDocumentPermission(name: String, maxResults: Int32? = nil, nextToken: String? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeDocumentPermissionResponse {
        try await self.contract.describeDocumentPermission(AmazonSSMContracts1.Request.DescribeDocumentPermission(name: name, maxResults: maxResults, nextToken: nextToken))
    }

    public func describeEffectiveInstanceAssociations(
        instanceId: String,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeEffectiveInstanceAssociationsResult {
        try await self.contract.describeEffectiveInstanceAssociations(
            AmazonSSMContracts1.Request.DescribeEffectiveInstanceAssociations(instanceId: instanceId, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeEffectivePatchesForPatchBaseline(
        baselineId: String,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeEffectivePatchesForPatchBaselineResult {
        try await self.contract.describeEffectivePatchesForPatchBaseline(
            AmazonSSMContracts1.Request.DescribeEffectivePatchesForPatchBaseline(baselineId: baselineId, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeInstanceAssociationsStatus(
        instanceId: String,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstanceAssociationsStatusResult {
        try await self.contract.describeInstanceAssociationsStatus(AmazonSSMContracts1.Request.DescribeInstanceAssociationsStatus(instanceId: instanceId, maxResults: maxResults, nextToken: nextToken))
    }

    public func describeInstanceInformation(
        instanceInformationFilterList: [Amazon.SSM.InstanceInformationFilter]? = nil,
        filters: [Amazon.SSM.InstanceInformationStringFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstanceInformationResult {
        try await self.contract.describeInstanceInformation(
            AmazonSSMContracts1.Request.DescribeInstanceInformation(instanceInformationFilterList: instanceInformationFilterList, filters: filters, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeInstancePatchStates(
        instanceIds: [String],
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstancePatchStatesResult {
        try await self.contract.describeInstancePatchStates(AmazonSSMContracts1.Request.DescribeInstancePatchStates(instanceIds: instanceIds, nextToken: nextToken, maxResults: maxResults))
    }

    public func describeInstancePatchStatesForPatchGroup(
        patchGroup: String,
        filters: [Amazon.SSM.InstancePatchStateFilter]? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstancePatchStatesForPatchGroupResult {
        try await self.contract.describeInstancePatchStatesForPatchGroup(
            AmazonSSMContracts1.Request.DescribeInstancePatchStatesForPatchGroup(patchGroup: patchGroup, filters: filters, nextToken: nextToken, maxResults: maxResults)
        )
    }

    public func describeInstancePatches(
        instanceId: String,
        filters: [Amazon.SSM.PatchOrchestratorFilter]? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstancePatchesResult {
        try await self.contract.describeInstancePatches(AmazonSSMContracts1.Request.DescribeInstancePatches(instanceId: instanceId, filters: filters, nextToken: nextToken, maxResults: maxResults))
    }

    public func describeInstanceProperties(
        instancePropertyFilterList: [Amazon.SSM.InstancePropertyFilter]? = nil,
        filtersWithOperator: [Amazon.SSM.InstancePropertyStringFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInstancePropertiesResult {
        try await self.contract.describeInstanceProperties(
            AmazonSSMContracts1.Request.DescribeInstanceProperties(
                instancePropertyFilterList: instancePropertyFilterList,
                filtersWithOperator: filtersWithOperator,
                maxResults: maxResults,
                nextToken: nextToken
            )
        )
    }

    public func describeInventoryDeletions(
        deletionId: String? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeInventoryDeletionsResult {
        try await self.contract.describeInventoryDeletions(AmazonSSMContracts1.Request.DescribeInventoryDeletions(deletionId: deletionId, nextToken: nextToken, maxResults: maxResults))
    }

    public func describeMaintenanceWindowExecutionTaskInvocations(
        windowExecutionId: String,
        taskId: String,
        filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowExecutionTaskInvocationsResult {
        try await self.contract.describeMaintenanceWindowExecutionTaskInvocations(
            AmazonSSMContracts1.Request.DescribeMaintenanceWindowExecutionTaskInvocations(
                windowExecutionId: windowExecutionId,
                taskId: taskId,
                filters: filters,
                maxResults: maxResults,
                nextToken: nextToken
            )
        )
    }

    public func describeMaintenanceWindowExecutionTasks(
        windowExecutionId: String,
        filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowExecutionTasksResult {
        try await self.contract.describeMaintenanceWindowExecutionTasks(
            AmazonSSMContracts1.Request.DescribeMaintenanceWindowExecutionTasks(windowExecutionId: windowExecutionId, filters: filters, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeMaintenanceWindowExecutions(
        windowId: String,
        filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowExecutionsResult {
        try await self.contract.describeMaintenanceWindowExecutions(
            AmazonSSMContracts1.Request.DescribeMaintenanceWindowExecutions(windowId: windowId, filters: filters, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeMaintenanceWindowSchedule(
        windowId: String? = nil,
        targets: [Amazon.SSM.Target]? = nil,
        resourceType: AmazonSSMContracts1.Request.DescribeMaintenanceWindowSchedule.ResourceType? = nil,
        filters: [Amazon.SSM.PatchOrchestratorFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowScheduleResult {
        try await self.contract.describeMaintenanceWindowSchedule(
            AmazonSSMContracts1.Request.DescribeMaintenanceWindowSchedule(
                windowId: windowId,
                targets: targets,
                resourceType: resourceType,
                filters: filters,
                maxResults: maxResults,
                nextToken: nextToken
            )
        )
    }

    public func describeMaintenanceWindowTargets(
        windowId: String,
        filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowTargetsResult {
        try await self.contract.describeMaintenanceWindowTargets(
            AmazonSSMContracts1.Request.DescribeMaintenanceWindowTargets(windowId: windowId, filters: filters, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeMaintenanceWindowTasks(
        windowId: String,
        filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowTasksResult {
        try await self.contract.describeMaintenanceWindowTasks(
            AmazonSSMContracts1.Request.DescribeMaintenanceWindowTasks(windowId: windowId, filters: filters, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeMaintenanceWindows(
        filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowsResult {
        try await self.contract.describeMaintenanceWindows(AmazonSSMContracts1.Request.DescribeMaintenanceWindows(filters: filters, maxResults: maxResults, nextToken: nextToken))
    }

    public func describeMaintenanceWindowsForTarget(
        targets: [Amazon.SSM.Target],
        resourceType: AmazonSSMContracts1.Request.DescribeMaintenanceWindowsForTarget.ResourceType,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeMaintenanceWindowsForTargetResult {
        try await self.contract.describeMaintenanceWindowsForTarget(
            AmazonSSMContracts1.Request.DescribeMaintenanceWindowsForTarget(targets: targets, resourceType: resourceType, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeOpsItems(
        opsItemFilters: [Amazon.SSM.OpsItemFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeOpsItemsResponse {
        try await self.contract.describeOpsItems(AmazonSSMContracts1.Request.DescribeOpsItems(opsItemFilters: opsItemFilters, maxResults: maxResults, nextToken: nextToken))
    }

    public func describeParameters(
        filters: [Amazon.SSM.ParametersFilter]? = nil,
        parameterFilters: [Amazon.SSM.ParameterStringFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        shared: Bool? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeParametersResult {
        try await self.contract.describeParameters(
            AmazonSSMContracts1.Request.DescribeParameters(filters: filters, parameterFilters: parameterFilters, maxResults: maxResults, nextToken: nextToken, shared: shared)
        )
    }

    public func describePatchBaselines(
        filters: [Amazon.SSM.PatchOrchestratorFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribePatchBaselinesResult {
        try await self.contract.describePatchBaselines(AmazonSSMContracts1.Request.DescribePatchBaselines(filters: filters, maxResults: maxResults, nextToken: nextToken))
    }

    public func describePatchGroupState(patchGroup: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribePatchGroupStateResult {
        try await self.contract.describePatchGroupState(AmazonSSMContracts1.Request.DescribePatchGroupState(patchGroup: patchGroup))
    }

    public func describePatchGroups(
        maxResults: Int32? = nil,
        filters: [Amazon.SSM.PatchOrchestratorFilter]? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribePatchGroupsResult {
        try await self.contract.describePatchGroups(AmazonSSMContracts1.Request.DescribePatchGroups(maxResults: maxResults, filters: filters, nextToken: nextToken))
    }

    public func describePatchProperties(
        operatingSystem: AmazonSSMContracts1.Request.DescribePatchProperties.OperatingSystem,
        property: AmazonSSMContracts1.Request.DescribePatchProperties.Property,
        patchSet: AmazonSSMContracts1.Request.DescribePatchProperties.PatchSet? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribePatchPropertiesResult {
        try await self.contract.describePatchProperties(
            AmazonSSMContracts1.Request.DescribePatchProperties(operatingSystem: operatingSystem, property: property, patchSet: patchSet, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeSessions(
        state: AmazonSSMContracts1.Request.DescribeSessions.State,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        filters: [Amazon.SSM.SessionFilter]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.DescribeSessionsResponse {
        try await self.contract.describeSessions(AmazonSSMContracts1.Request.DescribeSessions(state: state, maxResults: maxResults, nextToken: nextToken, filters: filters))
    }

    public func disassociateOpsItemRelatedItem(opsItemId: String, associationId: String) async throws(Amazon.SSM.Failure) {
        try await self.contract.disassociateOpsItemRelatedItem(AmazonSSMContracts1.Request.DisassociateOpsItemRelatedItem(opsItemId: opsItemId, associationId: associationId))
    }

    public func getAccessToken(accessRequestId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetAccessTokenResponse {
        try await self.contract.getAccessToken(AmazonSSMContracts1.Request.GetAccessToken(accessRequestId: accessRequestId))
    }

    public func getAutomationExecution(automationExecutionId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetAutomationExecutionResult {
        try await self.contract.getAutomationExecution(AmazonSSMContracts1.Request.GetAutomationExecution(automationExecutionId: automationExecutionId))
    }

    public func getCalendarState(calendarNames: [String], atTime: String? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetCalendarStateResponse {
        try await self.contract.getCalendarState(AmazonSSMContracts1.Request.GetCalendarState(calendarNames: calendarNames, atTime: atTime))
    }

    public func getCloudConnector(cloudConnectorId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetCloudConnectorResult {
        try await self.contract.getCloudConnector(AmazonSSMContracts1.Request.GetCloudConnector(cloudConnectorId: cloudConnectorId))
    }

    public func getCommandInvocation(commandId: String, instanceId: String, pluginName: String? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetCommandInvocationResult {
        try await self.contract.getCommandInvocation(AmazonSSMContracts1.Request.GetCommandInvocation(commandId: commandId, instanceId: instanceId, pluginName: pluginName))
    }

    public func getConnectionStatus(target: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetConnectionStatusResponse {
        try await self.contract.getConnectionStatus(AmazonSSMContracts1.Request.GetConnectionStatus(target: target))
    }

    public func getDefaultPatchBaseline(
        operatingSystem: AmazonSSMContracts1.Request.GetDefaultPatchBaseline.OperatingSystem? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetDefaultPatchBaselineResult {
        try await self.contract.getDefaultPatchBaseline(AmazonSSMContracts1.Request.GetDefaultPatchBaseline(operatingSystem: operatingSystem))
    }

    public func getDeployablePatchSnapshotForInstance(
        instanceId: String,
        snapshotId: String,
        baselineOverride: Amazon.SSM.BaselineOverride? = nil,
        useS3DualStackEndpoint: Bool? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetDeployablePatchSnapshotForInstanceResult {
        try await self.contract.getDeployablePatchSnapshotForInstance(
            AmazonSSMContracts1.Request.GetDeployablePatchSnapshotForInstance(
                instanceId: instanceId,
                snapshotId: snapshotId,
                baselineOverride: baselineOverride,
                useS3DualStackEndpoint: useS3DualStackEndpoint
            )
        )
    }

    public func getDocument(
        name: String,
        versionName: String? = nil,
        documentVersion: String? = nil,
        documentFormat: AmazonSSMContracts1.Request.GetDocument.DocumentFormat? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetDocumentResult {
        try await self.contract.getDocument(AmazonSSMContracts1.Request.GetDocument(name: name, versionName: versionName, documentVersion: documentVersion, documentFormat: documentFormat))
    }

    public func getExecutionPreview(executionPreviewId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetExecutionPreviewResponse {
        try await self.contract.getExecutionPreview(AmazonSSMContracts1.Request.GetExecutionPreview(executionPreviewId: executionPreviewId))
    }

    public func getInventory(
        filters: [Amazon.SSM.InventoryFilter]? = nil,
        aggregators: [Amazon.SSM.InventoryAggregator]? = nil,
        resultAttributes: [Amazon.SSM.ResultAttribute]? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetInventoryResult {
        try await self.contract.getInventory(
            AmazonSSMContracts1.Request.GetInventory(filters: filters, aggregators: aggregators, resultAttributes: resultAttributes, nextToken: nextToken, maxResults: maxResults)
        )
    }

    public func getInventorySchema(
        typeName: String? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil,
        aggregator: Bool? = nil,
        subType: Bool? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetInventorySchemaResult {
        try await self.contract.getInventorySchema(
            AmazonSSMContracts1.Request.GetInventorySchema(typeName: typeName, nextToken: nextToken, maxResults: maxResults, aggregator: aggregator, subType: subType)
        )
    }

    public func getMaintenanceWindow(windowId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetMaintenanceWindowResult {
        try await self.contract.getMaintenanceWindow(AmazonSSMContracts1.Request.GetMaintenanceWindow(windowId: windowId))
    }

    public func getMaintenanceWindowExecution(windowExecutionId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetMaintenanceWindowExecutionResult {
        try await self.contract.getMaintenanceWindowExecution(AmazonSSMContracts1.Request.GetMaintenanceWindowExecution(windowExecutionId: windowExecutionId))
    }

    public func getMaintenanceWindowExecutionTask(windowExecutionId: String, taskId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetMaintenanceWindowExecutionTaskResult {
        try await self.contract.getMaintenanceWindowExecutionTask(AmazonSSMContracts1.Request.GetMaintenanceWindowExecutionTask(windowExecutionId: windowExecutionId, taskId: taskId))
    }

    public func getMaintenanceWindowExecutionTaskInvocation(
        windowExecutionId: String,
        taskId: String,
        invocationId: String
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetMaintenanceWindowExecutionTaskInvocationResult {
        try await self.contract.getMaintenanceWindowExecutionTaskInvocation(
            AmazonSSMContracts1.Request.GetMaintenanceWindowExecutionTaskInvocation(windowExecutionId: windowExecutionId, taskId: taskId, invocationId: invocationId)
        )
    }

    public func getMaintenanceWindowTask(windowId: String, windowTaskId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetMaintenanceWindowTaskResult {
        try await self.contract.getMaintenanceWindowTask(AmazonSSMContracts1.Request.GetMaintenanceWindowTask(windowId: windowId, windowTaskId: windowTaskId))
    }

    public func getOpsItem(opsItemId: String, opsItemArn: String? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetOpsItemResponse {
        try await self.contract.getOpsItem(AmazonSSMContracts1.Request.GetOpsItem(opsItemId: opsItemId, opsItemArn: opsItemArn))
    }

    public func getOpsMetadata(opsMetadataArn: String, maxResults: Int32? = nil, nextToken: String? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetOpsMetadataResult {
        try await self.contract.getOpsMetadata(AmazonSSMContracts1.Request.GetOpsMetadata(opsMetadataArn: opsMetadataArn, maxResults: maxResults, nextToken: nextToken))
    }

    public func getOpsSummary(
        syncName: String? = nil,
        filters: [Amazon.SSM.OpsFilter]? = nil,
        aggregators: [Amazon.SSM.OpsAggregator]? = nil,
        resultAttributes: [Amazon.SSM.OpsResultAttribute]? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetOpsSummaryResult {
        try await self.contract.getOpsSummary(
            AmazonSSMContracts1.Request.GetOpsSummary(syncName: syncName, filters: filters, aggregators: aggregators, resultAttributes: resultAttributes, nextToken: nextToken, maxResults: maxResults)
        )
    }

    public func getParameter(name: String, withDecryption: Bool? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetParameterResult {
        try await self.contract.getParameter(AmazonSSMContracts1.Request.GetParameter(name: name, withDecryption: withDecryption))
    }

    public func getParameterHistory(
        name: String,
        withDecryption: Bool? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetParameterHistoryResult {
        try await self.contract.getParameterHistory(AmazonSSMContracts1.Request.GetParameterHistory(name: name, withDecryption: withDecryption, maxResults: maxResults, nextToken: nextToken))
    }

    public func getParameters(names: [String], withDecryption: Bool? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetParametersResult {
        try await self.contract.getParameters(AmazonSSMContracts1.Request.GetParameters(names: names, withDecryption: withDecryption))
    }

    public func getParametersByPath(
        path: String,
        recursive: Bool? = nil,
        parameterFilters: [Amazon.SSM.ParameterStringFilter]? = nil,
        withDecryption: Bool? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetParametersByPathResult {
        try await self.contract.getParametersByPath(
            AmazonSSMContracts1.Request.GetParametersByPath(
                path: path,
                recursive: recursive,
                parameterFilters: parameterFilters,
                withDecryption: withDecryption,
                maxResults: maxResults,
                nextToken: nextToken
            )
        )
    }

    public func getPatchBaseline(baselineId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetPatchBaselineResult {
        try await self.contract.getPatchBaseline(AmazonSSMContracts1.Request.GetPatchBaseline(baselineId: baselineId))
    }

    public func getPatchBaselineForPatchGroup(
        patchGroup: String,
        operatingSystem: AmazonSSMContracts1.Request.GetPatchBaselineForPatchGroup.OperatingSystem? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetPatchBaselineForPatchGroupResult {
        try await self.contract.getPatchBaselineForPatchGroup(AmazonSSMContracts1.Request.GetPatchBaselineForPatchGroup(patchGroup: patchGroup, operatingSystem: operatingSystem))
    }

    public func getResourcePolicies(resourceArn: String, nextToken: String? = nil, maxResults: Int32? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetResourcePoliciesResponse {
        try await self.contract.getResourcePolicies(AmazonSSMContracts1.Request.GetResourcePolicies(resourceArn: resourceArn, nextToken: nextToken, maxResults: maxResults))
    }

    public func getServiceSetting(settingId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.GetServiceSettingResult {
        try await self.contract.getServiceSetting(AmazonSSMContracts1.Request.GetServiceSetting(settingId: settingId))
    }

    public func labelParameterVersion(name: String, labels: [String], parameterVersion: Int64? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.LabelParameterVersionResult {
        try await self.contract.labelParameterVersion(AmazonSSMContracts1.Request.LabelParameterVersion(name: name, labels: labels, parameterVersion: parameterVersion))
    }

    public func listAssociationVersions(associationId: String, maxResults: Int32? = nil, nextToken: String? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListAssociationVersionsResult {
        try await self.contract.listAssociationVersions(AmazonSSMContracts1.Request.ListAssociationVersions(associationId: associationId, maxResults: maxResults, nextToken: nextToken))
    }

    public func listAssociations(
        associationFilterList: [Amazon.SSM.AssociationFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListAssociationsResult {
        try await self.contract.listAssociations(AmazonSSMContracts1.Request.ListAssociations(associationFilterList: associationFilterList, maxResults: maxResults, nextToken: nextToken))
    }

    public func listCloudConnectors(
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        filters: [Amazon.SSM.CloudConnectorFilter]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListCloudConnectorsResult {
        try await self.contract.listCloudConnectors(AmazonSSMContracts1.Request.ListCloudConnectors(maxResults: maxResults, nextToken: nextToken, filters: filters))
    }

    public func listCommandInvocations(
        commandId: String? = nil,
        instanceId: String? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        filters: [Amazon.SSM.CommandFilter]? = nil,
        details: Bool? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListCommandInvocationsResult {
        try await self.contract.listCommandInvocations(
            AmazonSSMContracts1.Request.ListCommandInvocations(commandId: commandId, instanceId: instanceId, maxResults: maxResults, nextToken: nextToken, filters: filters, details: details)
        )
    }

    public func listCommands(
        commandId: String? = nil,
        instanceId: String? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        filters: [Amazon.SSM.CommandFilter]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListCommandsResult {
        try await self.contract.listCommands(AmazonSSMContracts1.Request.ListCommands(commandId: commandId, instanceId: instanceId, maxResults: maxResults, nextToken: nextToken, filters: filters))
    }

    public func listComplianceItems(
        filters: [Amazon.SSM.ComplianceStringFilter]? = nil,
        resourceIds: [String]? = nil,
        resourceTypes: [String]? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListComplianceItemsResult {
        try await self.contract.listComplianceItems(
            AmazonSSMContracts1.Request.ListComplianceItems(filters: filters, resourceIds: resourceIds, resourceTypes: resourceTypes, nextToken: nextToken, maxResults: maxResults)
        )
    }

    public func listComplianceSummaries(
        filters: [Amazon.SSM.ComplianceStringFilter]? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListComplianceSummariesResult {
        try await self.contract.listComplianceSummaries(AmazonSSMContracts1.Request.ListComplianceSummaries(filters: filters, nextToken: nextToken, maxResults: maxResults))
    }

    public func listDocumentMetadataHistory(
        name: String,
        documentVersion: String? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListDocumentMetadataHistoryResponse {
        try await self.contract.listDocumentMetadataHistory(
            AmazonSSMContracts1.Request.ListDocumentMetadataHistory(name: name, documentVersion: documentVersion, nextToken: nextToken, maxResults: maxResults)
        )
    }

    public func listDocumentVersions(name: String, maxResults: Int32? = nil, nextToken: String? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListDocumentVersionsResult {
        try await self.contract.listDocumentVersions(AmazonSSMContracts1.Request.ListDocumentVersions(name: name, maxResults: maxResults, nextToken: nextToken))
    }

    public func listDocuments(
        documentFilterList: [Amazon.SSM.DocumentFilter]? = nil,
        filters: [Amazon.SSM.DocumentKeyValuesFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListDocumentsResult {
        try await self.contract.listDocuments(AmazonSSMContracts1.Request.ListDocuments(documentFilterList: documentFilterList, filters: filters, maxResults: maxResults, nextToken: nextToken))
    }

    public func listInventoryEntries(
        instanceId: String,
        typeName: String,
        filters: [Amazon.SSM.InventoryFilter]? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListInventoryEntriesResult {
        try await self.contract.listInventoryEntries(
            AmazonSSMContracts1.Request.ListInventoryEntries(instanceId: instanceId, typeName: typeName, filters: filters, nextToken: nextToken, maxResults: maxResults)
        )
    }

    public func listNodes(
        syncName: String? = nil,
        filters: [Amazon.SSM.NodeFilter]? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListNodesResult {
        try await self.contract.listNodes(AmazonSSMContracts1.Request.ListNodes(syncName: syncName, filters: filters, nextToken: nextToken, maxResults: maxResults))
    }

    public func listNodesSummary(
        aggregators: [Amazon.SSM.NodeAggregator],
        syncName: String? = nil,
        filters: [Amazon.SSM.NodeFilter]? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListNodesSummaryResult {
        try await self.contract.listNodesSummary(
            AmazonSSMContracts1.Request.ListNodesSummary(aggregators: aggregators, syncName: syncName, filters: filters, nextToken: nextToken, maxResults: maxResults)
        )
    }

    public func listOpsItemEvents(
        filters: [Amazon.SSM.OpsItemEventFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListOpsItemEventsResponse {
        try await self.contract.listOpsItemEvents(AmazonSSMContracts1.Request.ListOpsItemEvents(filters: filters, maxResults: maxResults, nextToken: nextToken))
    }

    public func listOpsItemRelatedItems(
        opsItemId: String? = nil,
        filters: [Amazon.SSM.OpsItemRelatedItemsFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListOpsItemRelatedItemsResponse {
        try await self.contract.listOpsItemRelatedItems(AmazonSSMContracts1.Request.ListOpsItemRelatedItems(opsItemId: opsItemId, filters: filters, maxResults: maxResults, nextToken: nextToken))
    }

    public func listOpsMetadata(
        filters: [Amazon.SSM.OpsMetadataFilter]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListOpsMetadataResult {
        try await self.contract.listOpsMetadata(AmazonSSMContracts1.Request.ListOpsMetadata(filters: filters, maxResults: maxResults, nextToken: nextToken))
    }

    public func listResourceComplianceSummaries(
        filters: [Amazon.SSM.ComplianceStringFilter]? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListResourceComplianceSummariesResult {
        try await self.contract.listResourceComplianceSummaries(AmazonSSMContracts1.Request.ListResourceComplianceSummaries(filters: filters, nextToken: nextToken, maxResults: maxResults))
    }

    public func listResourceDataSync(syncType: String? = nil, nextToken: String? = nil, maxResults: Int32? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListResourceDataSyncResult {
        try await self.contract.listResourceDataSync(AmazonSSMContracts1.Request.ListResourceDataSync(syncType: syncType, nextToken: nextToken, maxResults: maxResults))
    }

    public func listTagsForResource(
        resourceType: AmazonSSMContracts1.Request.ListTagsForResource.ResourceType,
        resourceId: String
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ListTagsForResourceResult {
        try await self.contract.listTagsForResource(AmazonSSMContracts1.Request.ListTagsForResource(resourceType: resourceType, resourceId: resourceId))
    }

    public func modifyDocumentPermission(name: String, accountIdsToAdd: [String]? = nil, accountIdsToRemove: [String]? = nil, sharedDocumentVersion: String? = nil) async throws(Amazon.SSM.Failure) {
        try await self.contract.modifyDocumentPermission(
            AmazonSSMContracts1.Request.ModifyDocumentPermission(name: name, accountIdsToAdd: accountIdsToAdd, accountIdsToRemove: accountIdsToRemove, sharedDocumentVersion: sharedDocumentVersion)
        )
    }

    public func putComplianceItems(
        resourceId: String,
        resourceType: String,
        complianceType: String,
        executionSummary: Amazon.SSM.ComplianceExecutionSummary,
        items: [Amazon.SSM.ComplianceItemEntry],
        itemContentHash: String? = nil,
        uploadType: AmazonSSMContracts1.Request.PutComplianceItems.UploadType? = nil
    ) async throws(Amazon.SSM.Failure) {
        try await self.contract.putComplianceItems(
            AmazonSSMContracts1.Request.PutComplianceItems(
                resourceId: resourceId,
                resourceType: resourceType,
                complianceType: complianceType,
                executionSummary: executionSummary,
                items: items,
                itemContentHash: itemContentHash,
                uploadType: uploadType
            )
        )
    }

    public func putInventory(instanceId: String, items: [Amazon.SSM.InventoryItem]) async throws(Amazon.SSM.Failure) -> Amazon.SSM.PutInventoryResult {
        try await self.contract.putInventory(AmazonSSMContracts1.Request.PutInventory(instanceId: instanceId, items: items))
    }

    public func putParameter(
        name: String,
        value: String,
        description: String? = nil,
        type: AmazonSSMContracts1.Request.PutParameter.TypeValue? = nil,
        keyId: String? = nil,
        overwrite: Bool? = nil,
        allowedPattern: String? = nil,
        tags: [Amazon.SSM.Tag]? = nil,
        tier: AmazonSSMContracts1.Request.PutParameter.Tier? = nil,
        policies: String? = nil,
        dataType: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.PutParameterResult {
        try await self.contract.putParameter(
            AmazonSSMContracts1.Request.PutParameter(
                name: name,
                value: value,
                description: description,
                type: type,
                keyId: keyId,
                overwrite: overwrite,
                allowedPattern: allowedPattern,
                tags: tags,
                tier: tier,
                policies: policies,
                dataType: dataType
            )
        )
    }

    public func putResourcePolicy(resourceArn: String, policy: String, policyId: String? = nil, policyHash: String? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.PutResourcePolicyResponse {
        try await self.contract.putResourcePolicy(AmazonSSMContracts1.Request.PutResourcePolicy(resourceArn: resourceArn, policy: policy, policyId: policyId, policyHash: policyHash))
    }

    public func registerDefaultHostManagementConfiguration(
        permissionModel: AmazonSSMContracts1.Request.RegisterDefaultHostManagementConfiguration.PermissionModel,
        roleArn: String? = nil,
        overwrite: Bool? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.RegisterDefaultHostManagementConfigurationResult {
        try await self.contract.registerDefaultHostManagementConfiguration(
            AmazonSSMContracts1.Request.RegisterDefaultHostManagementConfiguration(permissionModel: permissionModel, roleArn: roleArn, overwrite: overwrite)
        )
    }

    public func registerDefaultPatchBaseline(baselineId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.RegisterDefaultPatchBaselineResult {
        try await self.contract.registerDefaultPatchBaseline(AmazonSSMContracts1.Request.RegisterDefaultPatchBaseline(baselineId: baselineId))
    }

    public func registerPatchBaselineForPatchGroup(baselineId: String, patchGroup: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.RegisterPatchBaselineForPatchGroupResult {
        try await self.contract.registerPatchBaselineForPatchGroup(AmazonSSMContracts1.Request.RegisterPatchBaselineForPatchGroup(baselineId: baselineId, patchGroup: patchGroup))
    }

    public func registerTargetWithMaintenanceWindow(
        windowId: String,
        resourceType: AmazonSSMContracts1.Request.RegisterTargetWithMaintenanceWindow.ResourceType,
        targets: [Amazon.SSM.Target],
        ownerInformation: String? = nil,
        name: String? = nil,
        description: String? = nil,
        clientToken: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.RegisterTargetWithMaintenanceWindowResult {
        try await self.contract.registerTargetWithMaintenanceWindow(
            AmazonSSMContracts1.Request.RegisterTargetWithMaintenanceWindow(
                windowId: windowId,
                resourceType: resourceType,
                targets: targets,
                ownerInformation: ownerInformation,
                name: name,
                description: description,
                clientToken: clientToken
            )
        )
    }

    public func registerTaskWithMaintenanceWindow(
        windowId: String,
        taskArn: String,
        taskType: AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow.TaskType,
        targets: [Amazon.SSM.Target]? = nil,
        serviceRoleArn: String? = nil,
        taskParameters: [String: Amazon.SSM.MaintenanceWindowTaskParameterValueExpression]? = nil,
        taskInvocationParameters: Amazon.SSM.MaintenanceWindowTaskInvocationParameters? = nil,
        priority: Int32? = nil,
        maxConcurrency: String? = nil,
        maxErrors: String? = nil,
        loggingInfo: Amazon.SSM.LoggingInfo? = nil,
        name: String? = nil,
        description: String? = nil,
        clientToken: String? = nil,
        cutoffBehavior: AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow.CutoffBehavior? = nil,
        alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.RegisterTaskWithMaintenanceWindowResult {
        try await self.contract.registerTaskWithMaintenanceWindow(
            AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow(
                windowId: windowId,
                taskArn: taskArn,
                taskType: taskType,
                targets: targets,
                serviceRoleArn: serviceRoleArn,
                taskParameters: taskParameters,
                taskInvocationParameters: taskInvocationParameters,
                priority: priority,
                maxConcurrency: maxConcurrency,
                maxErrors: maxErrors,
                loggingInfo: loggingInfo,
                name: name,
                description: description,
                clientToken: clientToken,
                cutoffBehavior: cutoffBehavior,
                alarmConfiguration: alarmConfiguration
            )
        )
    }

    public func removeTagsFromResource(resourceType: AmazonSSMContracts1.Request.RemoveTagsFromResource.ResourceType, resourceId: String, tagKeys: [String]) async throws(Amazon.SSM.Failure) {
        try await self.contract.removeTagsFromResource(AmazonSSMContracts1.Request.RemoveTagsFromResource(resourceType: resourceType, resourceId: resourceId, tagKeys: tagKeys))
    }

    public func resetServiceSetting(settingId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ResetServiceSettingResult {
        try await self.contract.resetServiceSetting(AmazonSSMContracts1.Request.ResetServiceSetting(settingId: settingId))
    }

    public func resumeSession(sessionId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ResumeSessionResponse {
        try await self.contract.resumeSession(AmazonSSMContracts1.Request.ResumeSession(sessionId: sessionId))
    }

    public func sendAutomationSignal(
        automationExecutionId: String,
        signalType: AmazonSSMContracts1.Request.SendAutomationSignal.SignalType,
        payload: [String: [String]]? = nil
    ) async throws(Amazon.SSM.Failure) {
        try await self.contract.sendAutomationSignal(AmazonSSMContracts1.Request.SendAutomationSignal(automationExecutionId: automationExecutionId, signalType: signalType, payload: payload))
    }

    public func sendCommand(
        documentName: String,
        instanceIds: [String]? = nil,
        targets: [Amazon.SSM.Target]? = nil,
        documentVersion: String? = nil,
        documentHash: String? = nil,
        documentHashType: AmazonSSMContracts1.Request.SendCommand.DocumentHashType? = nil,
        timeoutSeconds: Int32? = nil,
        comment: String? = nil,
        parameters: [String: [String]]? = nil,
        outputS3Region: String? = nil,
        outputS3BucketName: String? = nil,
        outputS3KeyPrefix: String? = nil,
        maxConcurrency: String? = nil,
        maxErrors: String? = nil,
        serviceRoleArn: String? = nil,
        notificationConfig: Amazon.SSM.NotificationConfig? = nil,
        cloudWatchOutputConfig: Amazon.SSM.CloudWatchOutputConfig? = nil,
        alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.SendCommandResult {
        try await self.contract.sendCommand(
            AmazonSSMContracts1.Request.SendCommand(
                documentName: documentName,
                instanceIds: instanceIds,
                targets: targets,
                documentVersion: documentVersion,
                documentHash: documentHash,
                documentHashType: documentHashType,
                timeoutSeconds: timeoutSeconds,
                comment: comment,
                parameters: parameters,
                outputS3Region: outputS3Region,
                outputS3BucketName: outputS3BucketName,
                outputS3KeyPrefix: outputS3KeyPrefix,
                maxConcurrency: maxConcurrency,
                maxErrors: maxErrors,
                serviceRoleArn: serviceRoleArn,
                notificationConfig: notificationConfig,
                cloudWatchOutputConfig: cloudWatchOutputConfig,
                alarmConfiguration: alarmConfiguration
            )
        )
    }

    public func startAccessRequest(reason: String, targets: [Amazon.SSM.Target], tags: [Amazon.SSM.Tag]? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.StartAccessRequestResponse {
        try await self.contract.startAccessRequest(AmazonSSMContracts1.Request.StartAccessRequest(reason: reason, targets: targets, tags: tags))
    }

    public func startAssociationsOnce(associationIds: [String]) async throws(Amazon.SSM.Failure) {
        try await self.contract.startAssociationsOnce(AmazonSSMContracts1.Request.StartAssociationsOnce(associationIds: associationIds))
    }

    public func startAutomationExecution(
        documentName: String,
        documentVersion: String? = nil,
        parameters: [String: [String]]? = nil,
        clientToken: String? = nil,
        mode: AmazonSSMContracts1.Request.StartAutomationExecution.Mode? = nil,
        targetParameterName: String? = nil,
        targets: [Amazon.SSM.Target]? = nil,
        targetMaps: [[String: [String]]]? = nil,
        maxConcurrency: String? = nil,
        maxErrors: String? = nil,
        targetLocations: [Amazon.SSM.TargetLocation]? = nil,
        tags: [Amazon.SSM.Tag]? = nil,
        alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil,
        targetLocationsUrl: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.StartAutomationExecutionResult {
        try await self.contract.startAutomationExecution(
            AmazonSSMContracts1.Request.StartAutomationExecution(
                documentName: documentName,
                documentVersion: documentVersion,
                parameters: parameters,
                clientToken: clientToken,
                mode: mode,
                targetParameterName: targetParameterName,
                targets: targets,
                targetMaps: targetMaps,
                maxConcurrency: maxConcurrency,
                maxErrors: maxErrors,
                targetLocations: targetLocations,
                tags: tags,
                alarmConfiguration: alarmConfiguration,
                targetLocationsUrl: targetLocationsUrl
            )
        )
    }

    public func startChangeRequestExecution(
        documentName: String,
        runbooks: [Amazon.SSM.Runbook],
        scheduledTime: Double? = nil,
        documentVersion: String? = nil,
        parameters: [String: [String]]? = nil,
        changeRequestName: String? = nil,
        clientToken: String? = nil,
        autoApprove: Bool? = nil,
        tags: [Amazon.SSM.Tag]? = nil,
        scheduledEndTime: Double? = nil,
        changeDetails: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.StartChangeRequestExecutionResult {
        try await self.contract.startChangeRequestExecution(
            AmazonSSMContracts1.Request.StartChangeRequestExecution(
                documentName: documentName,
                runbooks: runbooks,
                scheduledTime: scheduledTime,
                documentVersion: documentVersion,
                parameters: parameters,
                changeRequestName: changeRequestName,
                clientToken: clientToken,
                autoApprove: autoApprove,
                tags: tags,
                scheduledEndTime: scheduledEndTime,
                changeDetails: changeDetails
            )
        )
    }

    public func startExecutionPreview(
        documentName: String,
        documentVersion: String? = nil,
        executionInputs: Amazon.SSM.ExecutionInputs? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.StartExecutionPreviewResponse {
        try await self.contract.startExecutionPreview(AmazonSSMContracts1.Request.StartExecutionPreview(documentName: documentName, documentVersion: documentVersion, executionInputs: executionInputs))
    }

    public func startSession(
        target: String,
        documentName: String? = nil,
        reason: String? = nil,
        parameters: [String: [String]]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.StartSessionResponse {
        try await self.contract.startSession(AmazonSSMContracts1.Request.StartSession(target: target, documentName: documentName, reason: reason, parameters: parameters))
    }

    public func stopAutomationExecution(automationExecutionId: String, type: AmazonSSMContracts1.Request.StopAutomationExecution.TypeValue? = nil) async throws(Amazon.SSM.Failure) {
        try await self.contract.stopAutomationExecution(AmazonSSMContracts1.Request.StopAutomationExecution(automationExecutionId: automationExecutionId, type: type))
    }

    public func terminateSession(sessionId: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.TerminateSessionResponse {
        try await self.contract.terminateSession(AmazonSSMContracts1.Request.TerminateSession(sessionId: sessionId))
    }

    public func unlabelParameterVersion(name: String, parameterVersion: Int64, labels: [String]) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UnlabelParameterVersionResult {
        try await self.contract.unlabelParameterVersion(AmazonSSMContracts1.Request.UnlabelParameterVersion(name: name, parameterVersion: parameterVersion, labels: labels))
    }

    public func updateAssociation(
        associationId: String,
        parameters: [String: [String]]? = nil,
        documentVersion: String? = nil,
        scheduleExpression: String? = nil,
        outputLocation: Amazon.SSM.InstanceAssociationOutputLocation? = nil,
        name: String? = nil,
        targets: [Amazon.SSM.Target]? = nil,
        associationName: String? = nil,
        associationVersion: String? = nil,
        automationTargetParameterName: String? = nil,
        maxErrors: String? = nil,
        maxConcurrency: String? = nil,
        complianceSeverity: AmazonSSMContracts1.Request.UpdateAssociation.ComplianceSeverity? = nil,
        syncCompliance: AmazonSSMContracts1.Request.UpdateAssociation.SyncCompliance? = nil,
        applyOnlyAtCronInterval: Bool? = nil,
        calendarNames: [String]? = nil,
        targetLocations: [Amazon.SSM.TargetLocation]? = nil,
        scheduleOffset: Int32? = nil,
        duration: Int32? = nil,
        targetMaps: [[String: [String]]]? = nil,
        alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil,
        associationDispatchAssumeRole: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateAssociationResult {
        try await self.contract.updateAssociation(
            AmazonSSMContracts1.Request.UpdateAssociation(
                associationId: associationId,
                parameters: parameters,
                documentVersion: documentVersion,
                scheduleExpression: scheduleExpression,
                outputLocation: outputLocation,
                name: name,
                targets: targets,
                associationName: associationName,
                associationVersion: associationVersion,
                automationTargetParameterName: automationTargetParameterName,
                maxErrors: maxErrors,
                maxConcurrency: maxConcurrency,
                complianceSeverity: complianceSeverity,
                syncCompliance: syncCompliance,
                applyOnlyAtCronInterval: applyOnlyAtCronInterval,
                calendarNames: calendarNames,
                targetLocations: targetLocations,
                scheduleOffset: scheduleOffset,
                duration: duration,
                targetMaps: targetMaps,
                alarmConfiguration: alarmConfiguration,
                associationDispatchAssumeRole: associationDispatchAssumeRole
            )
        )
    }

    public func updateAssociationStatus(
        name: String,
        instanceId: String,
        associationStatus: Amazon.SSM.AssociationStatus
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateAssociationStatusResult {
        try await self.contract.updateAssociationStatus(AmazonSSMContracts1.Request.UpdateAssociationStatus(name: name, instanceId: instanceId, associationStatus: associationStatus))
    }

    public func updateCloudConnector(
        cloudConnectorId: String,
        displayName: String? = nil,
        configuration: Amazon.SSM.CloudConnectorConfiguration? = nil,
        description: String? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateCloudConnectorResult {
        try await self.contract.updateCloudConnector(
            AmazonSSMContracts1.Request.UpdateCloudConnector(cloudConnectorId: cloudConnectorId, displayName: displayName, configuration: configuration, description: description)
        )
    }

    public func updateDocument(
        content: String,
        name: String,
        attachments: [Amazon.SSM.AttachmentsSource]? = nil,
        displayName: String? = nil,
        versionName: String? = nil,
        documentVersion: String? = nil,
        documentFormat: AmazonSSMContracts1.Request.UpdateDocument.DocumentFormat? = nil,
        targetType: String? = nil,
        cloudProviders: [AmazonSSMContracts1.Request.UpdateDocument.CloudProviders]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateDocumentResult {
        try await self.contract.updateDocument(
            AmazonSSMContracts1.Request.UpdateDocument(
                content: content,
                name: name,
                attachments: attachments,
                displayName: displayName,
                versionName: versionName,
                documentVersion: documentVersion,
                documentFormat: documentFormat,
                targetType: targetType,
                cloudProviders: cloudProviders
            )
        )
    }

    public func updateDocumentDefaultVersion(name: String, documentVersion: String) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateDocumentDefaultVersionResult {
        try await self.contract.updateDocumentDefaultVersion(AmazonSSMContracts1.Request.UpdateDocumentDefaultVersion(name: name, documentVersion: documentVersion))
    }

    public func updateDocumentMetadata(name: String, documentReviews: Amazon.SSM.DocumentReviews, documentVersion: String? = nil) async throws(Amazon.SSM.Failure) {
        try await self.contract.updateDocumentMetadata(AmazonSSMContracts1.Request.UpdateDocumentMetadata(name: name, documentReviews: documentReviews, documentVersion: documentVersion))
    }

    public func updateMaintenanceWindow(
        windowId: String,
        name: String? = nil,
        description: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        schedule: String? = nil,
        scheduleTimezone: String? = nil,
        scheduleOffset: Int32? = nil,
        duration: Int32? = nil,
        cutoff: Int32? = nil,
        allowUnassociatedTargets: Bool? = nil,
        enabled: Bool? = nil,
        replace: Bool? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateMaintenanceWindowResult {
        try await self.contract.updateMaintenanceWindow(
            AmazonSSMContracts1.Request.UpdateMaintenanceWindow(
                windowId: windowId,
                name: name,
                description: description,
                startDate: startDate,
                endDate: endDate,
                schedule: schedule,
                scheduleTimezone: scheduleTimezone,
                scheduleOffset: scheduleOffset,
                duration: duration,
                cutoff: cutoff,
                allowUnassociatedTargets: allowUnassociatedTargets,
                enabled: enabled,
                replace: replace
            )
        )
    }

    public func updateMaintenanceWindowTarget(
        windowId: String,
        windowTargetId: String,
        targets: [Amazon.SSM.Target]? = nil,
        ownerInformation: String? = nil,
        name: String? = nil,
        description: String? = nil,
        replace: Bool? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateMaintenanceWindowTargetResult {
        try await self.contract.updateMaintenanceWindowTarget(
            AmazonSSMContracts1.Request.UpdateMaintenanceWindowTarget(
                windowId: windowId,
                windowTargetId: windowTargetId,
                targets: targets,
                ownerInformation: ownerInformation,
                name: name,
                description: description,
                replace: replace
            )
        )
    }

    public func updateMaintenanceWindowTask(
        windowId: String,
        windowTaskId: String,
        targets: [Amazon.SSM.Target]? = nil,
        taskArn: String? = nil,
        serviceRoleArn: String? = nil,
        taskParameters: [String: Amazon.SSM.MaintenanceWindowTaskParameterValueExpression]? = nil,
        taskInvocationParameters: Amazon.SSM.MaintenanceWindowTaskInvocationParameters? = nil,
        priority: Int32? = nil,
        maxConcurrency: String? = nil,
        maxErrors: String? = nil,
        loggingInfo: Amazon.SSM.LoggingInfo? = nil,
        name: String? = nil,
        description: String? = nil,
        replace: Bool? = nil,
        cutoffBehavior: AmazonSSMContracts1.Request.UpdateMaintenanceWindowTask.CutoffBehavior? = nil,
        alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateMaintenanceWindowTaskResult {
        try await self.contract.updateMaintenanceWindowTask(
            AmazonSSMContracts1.Request.UpdateMaintenanceWindowTask(
                windowId: windowId,
                windowTaskId: windowTaskId,
                targets: targets,
                taskArn: taskArn,
                serviceRoleArn: serviceRoleArn,
                taskParameters: taskParameters,
                taskInvocationParameters: taskInvocationParameters,
                priority: priority,
                maxConcurrency: maxConcurrency,
                maxErrors: maxErrors,
                loggingInfo: loggingInfo,
                name: name,
                description: description,
                replace: replace,
                cutoffBehavior: cutoffBehavior,
                alarmConfiguration: alarmConfiguration
            )
        )
    }

    public func updateManagedInstanceRole(instanceId: String, iamRole: String) async throws(Amazon.SSM.Failure) {
        try await self.contract.updateManagedInstanceRole(AmazonSSMContracts1.Request.UpdateManagedInstanceRole(instanceId: instanceId, iamRole: iamRole))
    }

    public func updateOpsItem(
        opsItemId: String,
        description: String? = nil,
        operationalData: [String: Amazon.SSM.OpsItemDataValue]? = nil,
        operationalDataToDelete: [String]? = nil,
        notifications: [Amazon.SSM.OpsItemNotification]? = nil,
        priority: Int32? = nil,
        relatedOpsItems: [Amazon.SSM.RelatedOpsItem]? = nil,
        status: AmazonSSMContracts1.Request.UpdateOpsItem.Status? = nil,
        title: String? = nil,
        category: String? = nil,
        severity: String? = nil,
        actualStartTime: Double? = nil,
        actualEndTime: Double? = nil,
        plannedStartTime: Double? = nil,
        plannedEndTime: Double? = nil,
        opsItemArn: String? = nil
    ) async throws(Amazon.SSM.Failure) {
        try await self.contract.updateOpsItem(
            AmazonSSMContracts1.Request.UpdateOpsItem(
                opsItemId: opsItemId,
                description: description,
                operationalData: operationalData,
                operationalDataToDelete: operationalDataToDelete,
                notifications: notifications,
                priority: priority,
                relatedOpsItems: relatedOpsItems,
                status: status,
                title: title,
                category: category,
                severity: severity,
                actualStartTime: actualStartTime,
                actualEndTime: actualEndTime,
                plannedStartTime: plannedStartTime,
                plannedEndTime: plannedEndTime,
                opsItemArn: opsItemArn
            )
        )
    }

    public func updateOpsMetadata(
        opsMetadataArn: String,
        metadataToUpdate: [String: Amazon.SSM.MetadataValue]? = nil,
        keysToDelete: [String]? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdateOpsMetadataResult {
        try await self.contract.updateOpsMetadata(AmazonSSMContracts1.Request.UpdateOpsMetadata(opsMetadataArn: opsMetadataArn, metadataToUpdate: metadataToUpdate, keysToDelete: keysToDelete))
    }

    public func updatePatchBaseline(
        baselineId: String,
        name: String? = nil,
        globalFilters: Amazon.SSM.PatchFilterGroup? = nil,
        approvalRules: Amazon.SSM.PatchRuleGroup? = nil,
        approvedPatches: [String]? = nil,
        approvedPatchesComplianceLevel: AmazonSSMContracts1.Request.UpdatePatchBaseline.ApprovedPatchesComplianceLevel? = nil,
        approvedPatchesEnableNonSecurity: Bool? = nil,
        rejectedPatches: [String]? = nil,
        rejectedPatchesAction: AmazonSSMContracts1.Request.UpdatePatchBaseline.RejectedPatchesAction? = nil,
        description: String? = nil,
        sources: [Amazon.SSM.PatchSource]? = nil,
        availableSecurityUpdatesComplianceStatus: AmazonSSMContracts1.Request.UpdatePatchBaseline.AvailableSecurityUpdatesComplianceStatus? = nil,
        replace: Bool? = nil
    ) async throws(Amazon.SSM.Failure) -> Amazon.SSM.UpdatePatchBaselineResult {
        try await self.contract.updatePatchBaseline(
            AmazonSSMContracts1.Request.UpdatePatchBaseline(
                baselineId: baselineId,
                name: name,
                globalFilters: globalFilters,
                approvalRules: approvalRules,
                approvedPatches: approvedPatches,
                approvedPatchesComplianceLevel: approvedPatchesComplianceLevel,
                approvedPatchesEnableNonSecurity: approvedPatchesEnableNonSecurity,
                rejectedPatches: rejectedPatches,
                rejectedPatchesAction: rejectedPatchesAction,
                description: description,
                sources: sources,
                availableSecurityUpdatesComplianceStatus: availableSecurityUpdatesComplianceStatus,
                replace: replace
            )
        )
    }

    public func updateResourceDataSync(syncName: String, syncType: String, syncSource: Amazon.SSM.ResourceDataSyncSource) async throws(Amazon.SSM.Failure) {
        try await self.contract.updateResourceDataSync(AmazonSSMContracts1.Request.UpdateResourceDataSync(syncName: syncName, syncType: syncType, syncSource: syncSource))
    }

    public func updateServiceSetting(settingId: String, settingValue: String) async throws(Amazon.SSM.Failure) {
        try await self.contract.updateServiceSetting(AmazonSSMContracts1.Request.UpdateServiceSetting(settingId: settingId, settingValue: settingValue))
    }

    public func validateCloudConnector(cloudConnectorId: String, maxResults: Int32? = nil, nextToken: String? = nil) async throws(Amazon.SSM.Failure) -> Amazon.SSM.ValidateCloudConnectorResult {
        try await self.contract.validateCloudConnector(AmazonSSMContracts1.Request.ValidateCloudConnector(cloudConnectorId: cloudConnectorId, maxResults: maxResults, nextToken: nextToken))
    }
}
