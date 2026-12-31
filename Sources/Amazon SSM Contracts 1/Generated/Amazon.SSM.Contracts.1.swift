public import Amazon_SSM_Types
import Coder_Macros
public import JSON
public import JSON_Macros

extension AmazonSSMContracts1 {
    public enum Request {}
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddTagsToResource: Hashable, Sendable, JSON.Coded {
        @Named("ResourceType")
        public var resourceType: AmazonSSMContracts1.Request.AddTagsToResource.ResourceType
        @Named("ResourceId")
        public var resourceId: String
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]

        public init(resourceType: AmazonSSMContracts1.Request.AddTagsToResource.ResourceType, resourceId: String, tags: [Amazon.SSM.Tag]) {
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.tags = tags
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociateOpsItemRelatedItem: Hashable, Sendable, JSON.Coded {
        @Named("OpsItemId")
        public var opsItemId: String
        @Named("AssociationType")
        public var associationType: String
        @Named("ResourceType")
        public var resourceType: String
        @Named("ResourceUri")
        public var resourceUri: String

        public init(opsItemId: String, associationType: String, resourceType: String, resourceUri: String) {
            self.opsItemId = opsItemId
            self.associationType = associationType
            self.resourceType = resourceType
            self.resourceUri = resourceUri
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelCommand: Hashable, Sendable, JSON.Coded {
        @Named("CommandId")
        public var commandId: String
        @Named("InstanceIds")
        public var instanceIds: [String]?

        public init(commandId: String, instanceIds: [String]? = nil) {
            self.commandId = commandId
            self.instanceIds = instanceIds
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelMaintenanceWindowExecution: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionId")
        public var windowExecutionId: String

        public init(windowExecutionId: String) {
            self.windowExecutionId = windowExecutionId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateActivation: Hashable, Sendable, JSON.Coded {
        @Named("IamRole")
        public var iamRole: String
        @Named("Description")
        public var description: String?
        @Named("DefaultInstanceName")
        public var defaultInstanceName: String?
        @Named("RegistrationLimit")
        public var registrationLimit: Int32?
        @Named("ExpirationDate")
        public var expirationDate: Double?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?
        @Named("RegistrationMetadata")
        public var registrationMetadata: [Amazon.SSM.RegistrationMetadataItem]?

        public init(
            iamRole: String,
            description: String? = nil,
            defaultInstanceName: String? = nil,
            registrationLimit: Int32? = nil,
            expirationDate: Double? = nil,
            tags: [Amazon.SSM.Tag]? = nil,
            registrationMetadata: [Amazon.SSM.RegistrationMetadataItem]? = nil
        ) {
            self.iamRole = iamRole
            self.description = description
            self.defaultInstanceName = defaultInstanceName
            self.registrationLimit = registrationLimit
            self.expirationDate = expirationDate
            self.tags = tags
            self.registrationMetadata = registrationMetadata
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAssociation: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("ScheduleExpression")
        public var scheduleExpression: String?
        @Named("OutputLocation")
        public var outputLocation: Amazon.SSM.InstanceAssociationOutputLocation?
        @Named("AssociationName")
        public var associationName: String?
        @Named("AutomationTargetParameterName")
        public var automationTargetParameterName: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("ComplianceSeverity")
        public var complianceSeverity: AmazonSSMContracts1.Request.CreateAssociation.ComplianceSeverity?
        @Named("SyncCompliance")
        public var syncCompliance: AmazonSSMContracts1.Request.CreateAssociation.SyncCompliance?
        @Named("ApplyOnlyAtCronInterval")
        public var applyOnlyAtCronInterval: Bool?
        @Named("CalendarNames")
        public var calendarNames: [String]?
        @Named("TargetLocations")
        public var targetLocations: [Amazon.SSM.TargetLocation]?
        @Named("ScheduleOffset")
        public var scheduleOffset: Int32?
        @Named("Duration")
        public var duration: Int32?
        @Named("TargetMaps")
        public var targetMaps: [[String: [String]]]?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?
        @Named("AssociationDispatchAssumeRole")
        public var associationDispatchAssumeRole: String?

        public init(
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
        ) {
            self.name = name
            self.documentVersion = documentVersion
            self.instanceId = instanceId
            self.parameters = parameters
            self.targets = targets
            self.scheduleExpression = scheduleExpression
            self.outputLocation = outputLocation
            self.associationName = associationName
            self.automationTargetParameterName = automationTargetParameterName
            self.maxErrors = maxErrors
            self.maxConcurrency = maxConcurrency
            self.complianceSeverity = complianceSeverity
            self.syncCompliance = syncCompliance
            self.applyOnlyAtCronInterval = applyOnlyAtCronInterval
            self.calendarNames = calendarNames
            self.targetLocations = targetLocations
            self.scheduleOffset = scheduleOffset
            self.duration = duration
            self.targetMaps = targetMaps
            self.tags = tags
            self.alarmConfiguration = alarmConfiguration
            self.associationDispatchAssumeRole = associationDispatchAssumeRole
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAssociationBatch: Hashable, Sendable, JSON.Coded {
        @Named("Entries")
        public var entries: [Amazon.SSM.CreateAssociationBatchRequestEntry]
        @Named("AssociationDispatchAssumeRole")
        public var associationDispatchAssumeRole: String?

        public init(entries: [Amazon.SSM.CreateAssociationBatchRequestEntry], associationDispatchAssumeRole: String? = nil) {
            self.entries = entries
            self.associationDispatchAssumeRole = associationDispatchAssumeRole
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCloudConnector: Hashable, Sendable, JSON.Coded {
        @Named("DisplayName")
        public var displayName: String
        @Named("RoleArn")
        public var roleArn: String
        @Named("Configuration")
        public var configuration: Amazon.SSM.CloudConnectorConfiguration
        @Named("Description")
        public var description: String?
        @Named("ConfigConnectorArn")
        public var configConnectorArn: String?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?

        public init(
            displayName: String,
            roleArn: String,
            configuration: Amazon.SSM.CloudConnectorConfiguration,
            description: String? = nil,
            configConnectorArn: String? = nil,
            tags: [Amazon.SSM.Tag]? = nil
        ) {
            self.displayName = displayName
            self.roleArn = roleArn
            self.configuration = configuration
            self.description = description
            self.configConnectorArn = configConnectorArn
            self.tags = tags
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDocument: Hashable, Sendable, JSON.Coded {
        @Named("Content")
        public var content: String
        @Named("Name")
        public var name: String
        @Named("Requires")
        public var requires: [Amazon.SSM.DocumentRequires]?
        @Named("Attachments")
        public var attachments: [Amazon.SSM.AttachmentsSource]?
        @Named("DisplayName")
        public var displayName: String?
        @Named("VersionName")
        public var versionName: String?
        @Named("DocumentType")
        public var documentType: AmazonSSMContracts1.Request.CreateDocument.DocumentType?
        @Named("DocumentFormat")
        public var documentFormat: AmazonSSMContracts1.Request.CreateDocument.DocumentFormat?
        @Named("TargetType")
        public var targetType: String?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?
        @Named("CloudProviders")
        public var cloudProviders: [AmazonSSMContracts1.Request.CreateDocument.CloudProviders]?

        public init(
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
        ) {
            self.content = content
            self.name = name
            self.requires = requires
            self.attachments = attachments
            self.displayName = displayName
            self.versionName = versionName
            self.documentType = documentType
            self.documentFormat = documentFormat
            self.targetType = targetType
            self.tags = tags
            self.cloudProviders = cloudProviders
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMaintenanceWindow: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Schedule")
        public var schedule: String
        @Named("Duration")
        public var duration: Int32
        @Named("Cutoff")
        public var cutoff: Int32
        @Named("AllowUnassociatedTargets")
        public var allowUnassociatedTargets: Bool
        @Named("Description")
        public var description: String?
        @Named("StartDate")
        public var startDate: String?
        @Named("EndDate")
        public var endDate: String?
        @Named("ScheduleTimezone")
        public var scheduleTimezone: String?
        @Named("ScheduleOffset")
        public var scheduleOffset: Int32?
        @Named("ClientToken")
        public var clientToken: String?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?

        public init(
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
        ) {
            self.name = name
            self.schedule = schedule
            self.duration = duration
            self.cutoff = cutoff
            self.allowUnassociatedTargets = allowUnassociatedTargets
            self.description = description
            self.startDate = startDate
            self.endDate = endDate
            self.scheduleTimezone = scheduleTimezone
            self.scheduleOffset = scheduleOffset
            self.clientToken = clientToken
            self.tags = tags
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOpsItem: Hashable, Sendable, JSON.Coded {
        @Named("Description")
        public var description: String
        @Named("Source")
        public var source: String
        @Named("Title")
        public var title: String
        @Named("OpsItemType")
        public var opsItemType: String?
        @Named("OperationalData")
        public var operationalData: [String: Amazon.SSM.OpsItemDataValue]?
        @Named("Notifications")
        public var notifications: [Amazon.SSM.OpsItemNotification]?
        @Named("Priority")
        public var priority: Int32?
        @Named("RelatedOpsItems")
        public var relatedOpsItems: [Amazon.SSM.RelatedOpsItem]?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?
        @Named("Category")
        public var category: String?
        @Named("Severity")
        public var severity: String?
        @Named("ActualStartTime")
        public var actualStartTime: Double?
        @Named("ActualEndTime")
        public var actualEndTime: Double?
        @Named("PlannedStartTime")
        public var plannedStartTime: Double?
        @Named("PlannedEndTime")
        public var plannedEndTime: Double?
        @Named("AccountId")
        public var accountId: String?

        public init(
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
        ) {
            self.description = description
            self.source = source
            self.title = title
            self.opsItemType = opsItemType
            self.operationalData = operationalData
            self.notifications = notifications
            self.priority = priority
            self.relatedOpsItems = relatedOpsItems
            self.tags = tags
            self.category = category
            self.severity = severity
            self.actualStartTime = actualStartTime
            self.actualEndTime = actualEndTime
            self.plannedStartTime = plannedStartTime
            self.plannedEndTime = plannedEndTime
            self.accountId = accountId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOpsMetadata: Hashable, Sendable, JSON.Coded {
        @Named("ResourceId")
        public var resourceId: String
        @Named("Metadata")
        public var metadata: [String: Amazon.SSM.MetadataValue]?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?

        public init(resourceId: String, metadata: [String: Amazon.SSM.MetadataValue]? = nil, tags: [Amazon.SSM.Tag]? = nil) {
            self.resourceId = resourceId
            self.metadata = metadata
            self.tags = tags
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePatchBaseline: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("OperatingSystem")
        public var operatingSystem: AmazonSSMContracts1.Request.CreatePatchBaseline.OperatingSystem?
        @Named("GlobalFilters")
        public var globalFilters: Amazon.SSM.PatchFilterGroup?
        @Named("ApprovalRules")
        public var approvalRules: Amazon.SSM.PatchRuleGroup?
        @Named("ApprovedPatches")
        public var approvedPatches: [String]?
        @Named("ApprovedPatchesComplianceLevel")
        public var approvedPatchesComplianceLevel: AmazonSSMContracts1.Request.CreatePatchBaseline.ApprovedPatchesComplianceLevel?
        @Named("ApprovedPatchesEnableNonSecurity")
        public var approvedPatchesEnableNonSecurity: Bool?
        @Named("RejectedPatches")
        public var rejectedPatches: [String]?
        @Named("RejectedPatchesAction")
        public var rejectedPatchesAction: AmazonSSMContracts1.Request.CreatePatchBaseline.RejectedPatchesAction?
        @Named("Description")
        public var description: String?
        @Named("Sources")
        public var sources: [Amazon.SSM.PatchSource]?
        @Named("AvailableSecurityUpdatesComplianceStatus")
        public var availableSecurityUpdatesComplianceStatus: AmazonSSMContracts1.Request.CreatePatchBaseline.AvailableSecurityUpdatesComplianceStatus?
        @Named("ClientToken")
        public var clientToken: String?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?

        public init(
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
        ) {
            self.name = name
            self.operatingSystem = operatingSystem
            self.globalFilters = globalFilters
            self.approvalRules = approvalRules
            self.approvedPatches = approvedPatches
            self.approvedPatchesComplianceLevel = approvedPatchesComplianceLevel
            self.approvedPatchesEnableNonSecurity = approvedPatchesEnableNonSecurity
            self.rejectedPatches = rejectedPatches
            self.rejectedPatchesAction = rejectedPatchesAction
            self.description = description
            self.sources = sources
            self.availableSecurityUpdatesComplianceStatus = availableSecurityUpdatesComplianceStatus
            self.clientToken = clientToken
            self.tags = tags
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateResourceDataSync: Hashable, Sendable, JSON.Coded {
        @Named("SyncName")
        public var syncName: String
        @Named("S3Destination")
        public var s3Destination: Amazon.SSM.ResourceDataSyncS3Destination?
        @Named("SyncType")
        public var syncType: String?
        @Named("SyncSource")
        public var syncSource: Amazon.SSM.ResourceDataSyncSource?

        public init(syncName: String, s3Destination: Amazon.SSM.ResourceDataSyncS3Destination? = nil, syncType: String? = nil, syncSource: Amazon.SSM.ResourceDataSyncSource? = nil) {
            self.syncName = syncName
            self.s3Destination = s3Destination
            self.syncType = syncType
            self.syncSource = syncSource
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteActivation: Hashable, Sendable, JSON.Coded {
        @Named("ActivationId")
        public var activationId: String

        public init(activationId: String) {
            self.activationId = activationId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAssociation: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("AssociationId")
        public var associationId: String?

        public init(name: String? = nil, instanceId: String? = nil, associationId: String? = nil) {
            self.name = name
            self.instanceId = instanceId
            self.associationId = associationId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCloudConnector: Hashable, Sendable, JSON.Coded {
        @Named("CloudConnectorId")
        public var cloudConnectorId: String

        public init(cloudConnectorId: String) {
            self.cloudConnectorId = cloudConnectorId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDocument: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("VersionName")
        public var versionName: String?
        @Named("Force")
        public var force: Bool?

        public init(name: String, documentVersion: String? = nil, versionName: String? = nil, force: Bool? = nil) {
            self.name = name
            self.documentVersion = documentVersion
            self.versionName = versionName
            self.force = force
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteInventory: Hashable, Sendable, JSON.Coded {
        @Named("TypeName")
        public var typeName: String
        @Named("SchemaDeleteOption")
        public var schemaDeleteOption: AmazonSSMContracts1.Request.DeleteInventory.SchemaDeleteOption?
        @Named("DryRun")
        public var dryRun: Bool?
        @Named("ClientToken")
        public var clientToken: String?

        public init(typeName: String, schemaDeleteOption: AmazonSSMContracts1.Request.DeleteInventory.SchemaDeleteOption? = nil, dryRun: Bool? = nil, clientToken: String? = nil) {
            self.typeName = typeName
            self.schemaDeleteOption = schemaDeleteOption
            self.dryRun = dryRun
            self.clientToken = clientToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMaintenanceWindow: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String

        public init(windowId: String) {
            self.windowId = windowId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOpsItem: Hashable, Sendable, JSON.Coded {
        @Named("OpsItemId")
        public var opsItemId: String

        public init(opsItemId: String) {
            self.opsItemId = opsItemId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOpsMetadata: Hashable, Sendable, JSON.Coded {
        @Named("OpsMetadataArn")
        public var opsMetadataArn: String

        public init(opsMetadataArn: String) {
            self.opsMetadataArn = opsMetadataArn
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteParameter: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteParameters: Hashable, Sendable, JSON.Coded {
        @Named("Names")
        public var names: [String]

        public init(names: [String]) {
            self.names = names
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletePatchBaseline: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String

        public init(baselineId: String) {
            self.baselineId = baselineId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteResourceDataSync: Hashable, Sendable, JSON.Coded {
        @Named("SyncName")
        public var syncName: String
        @Named("SyncType")
        public var syncType: String?

        public init(syncName: String, syncType: String? = nil) {
            self.syncName = syncName
            self.syncType = syncType
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String
        @Named("PolicyId")
        public var policyId: String
        @Named("PolicyHash")
        public var policyHash: String
        @Named("DeletionMode")
        public var deletionMode: AmazonSSMContracts1.Request.DeleteResourcePolicy.DeletionMode?

        public init(resourceArn: String, policyId: String, policyHash: String, deletionMode: AmazonSSMContracts1.Request.DeleteResourcePolicy.DeletionMode? = nil) {
            self.resourceArn = resourceArn
            self.policyId = policyId
            self.policyHash = policyHash
            self.deletionMode = deletionMode
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeregisterDefaultHostManagementConfiguration: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeregisterManagedInstance: Hashable, Sendable, JSON.Coded {
        @Named("InstanceId")
        public var instanceId: String

        public init(instanceId: String) {
            self.instanceId = instanceId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeregisterPatchBaselineForPatchGroup: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String
        @Named("PatchGroup")
        public var patchGroup: String

        public init(baselineId: String, patchGroup: String) {
            self.baselineId = baselineId
            self.patchGroup = patchGroup
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeregisterTargetFromMaintenanceWindow: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String
        @Named("WindowTargetId")
        public var windowTargetId: String
        @Named("Safe")
        public var safe: Bool?

        public init(windowId: String, windowTargetId: String, safe: Bool? = nil) {
            self.windowId = windowId
            self.windowTargetId = windowTargetId
            self.safe = safe
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeregisterTaskFromMaintenanceWindow: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String
        @Named("WindowTaskId")
        public var windowTaskId: String

        public init(windowId: String, windowTaskId: String) {
            self.windowId = windowId
            self.windowTaskId = windowTaskId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeActivations: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.DescribeActivationsFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(filters: [Amazon.SSM.DescribeActivationsFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAssociation: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("AssociationId")
        public var associationId: String?
        @Named("AssociationVersion")
        public var associationVersion: String?

        public init(name: String? = nil, instanceId: String? = nil, associationId: String? = nil, associationVersion: String? = nil) {
            self.name = name
            self.instanceId = instanceId
            self.associationId = associationId
            self.associationVersion = associationVersion
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAssociationExecutionTargets: Hashable, Sendable, JSON.Coded {
        @Named("AssociationId")
        public var associationId: String
        @Named("ExecutionId")
        public var executionId: String
        @Named("Filters")
        public var filters: [Amazon.SSM.AssociationExecutionTargetsFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(associationId: String, executionId: String, filters: [Amazon.SSM.AssociationExecutionTargetsFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.associationId = associationId
            self.executionId = executionId
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAssociationExecutions: Hashable, Sendable, JSON.Coded {
        @Named("AssociationId")
        public var associationId: String
        @Named("Filters")
        public var filters: [Amazon.SSM.AssociationExecutionFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(associationId: String, filters: [Amazon.SSM.AssociationExecutionFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.associationId = associationId
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAutomationExecutions: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.AutomationExecutionFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(filters: [Amazon.SSM.AutomationExecutionFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAutomationStepExecutions: Hashable, Sendable, JSON.Coded {
        @Named("AutomationExecutionId")
        public var automationExecutionId: String
        @Named("Filters")
        public var filters: [Amazon.SSM.StepExecutionFilter]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("ReverseOrder")
        public var reverseOrder: Bool?

        public init(automationExecutionId: String, filters: [Amazon.SSM.StepExecutionFilter]? = nil, nextToken: String? = nil, maxResults: Int32? = nil, reverseOrder: Bool? = nil) {
            self.automationExecutionId = automationExecutionId
            self.filters = filters
            self.nextToken = nextToken
            self.maxResults = maxResults
            self.reverseOrder = reverseOrder
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAvailablePatches: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.PatchOrchestratorFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(filters: [Amazon.SSM.PatchOrchestratorFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDocument: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("VersionName")
        public var versionName: String?

        public init(name: String, documentVersion: String? = nil, versionName: String? = nil) {
            self.name = name
            self.documentVersion = documentVersion
            self.versionName = versionName
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDocumentPermission: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("PermissionType")
        public let permissionType: AmazonSSMContracts1.Request.DescribeDocumentPermission.PermissionType
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(name: String, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.name = name
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.permissionType = .share
        }

        private init(name: String, permissionType: AmazonSSMContracts1.Request.DescribeDocumentPermission.PermissionType, maxResults: Int32?, nextToken: String?) {
            self.name = name
            self.permissionType = permissionType
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeEffectiveInstanceAssociations: Hashable, Sendable, JSON.Coded {
        @Named("InstanceId")
        public var instanceId: String
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(instanceId: String, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.instanceId = instanceId
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeEffectivePatchesForPatchBaseline: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(baselineId: String, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.baselineId = baselineId
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInstanceAssociationsStatus: Hashable, Sendable, JSON.Coded {
        @Named("InstanceId")
        public var instanceId: String
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(instanceId: String, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.instanceId = instanceId
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInstanceInformation: Hashable, Sendable, JSON.Coded {
        @Named("InstanceInformationFilterList")
        public var instanceInformationFilterList: [Amazon.SSM.InstanceInformationFilter]?
        @Named("Filters")
        public var filters: [Amazon.SSM.InstanceInformationStringFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(
            instanceInformationFilterList: [Amazon.SSM.InstanceInformationFilter]? = nil,
            filters: [Amazon.SSM.InstanceInformationStringFilter]? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.instanceInformationFilterList = instanceInformationFilterList
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInstancePatchStates: Hashable, Sendable, JSON.Coded {
        @Named("InstanceIds")
        public var instanceIds: [String]
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(instanceIds: [String], nextToken: String? = nil, maxResults: Int32? = nil) {
            self.instanceIds = instanceIds
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInstancePatchStatesForPatchGroup: Hashable, Sendable, JSON.Coded {
        @Named("PatchGroup")
        public var patchGroup: String
        @Named("Filters")
        public var filters: [Amazon.SSM.InstancePatchStateFilter]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(patchGroup: String, filters: [Amazon.SSM.InstancePatchStateFilter]? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.patchGroup = patchGroup
            self.filters = filters
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInstancePatches: Hashable, Sendable, JSON.Coded {
        @Named("InstanceId")
        public var instanceId: String
        @Named("Filters")
        public var filters: [Amazon.SSM.PatchOrchestratorFilter]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(instanceId: String, filters: [Amazon.SSM.PatchOrchestratorFilter]? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.instanceId = instanceId
            self.filters = filters
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInstanceProperties: Hashable, Sendable, JSON.Coded {
        @Named("InstancePropertyFilterList")
        public var instancePropertyFilterList: [Amazon.SSM.InstancePropertyFilter]?
        @Named("FiltersWithOperator")
        public var filtersWithOperator: [Amazon.SSM.InstancePropertyStringFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(
            instancePropertyFilterList: [Amazon.SSM.InstancePropertyFilter]? = nil,
            filtersWithOperator: [Amazon.SSM.InstancePropertyStringFilter]? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.instancePropertyFilterList = instancePropertyFilterList
            self.filtersWithOperator = filtersWithOperator
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInventoryDeletions: Hashable, Sendable, JSON.Coded {
        @Named("DeletionId")
        public var deletionId: String?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(deletionId: String? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.deletionId = deletionId
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowExecutionTaskInvocations: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionId")
        public var windowExecutionId: String
        @Named("TaskId")
        public var taskId: String
        @Named("Filters")
        public var filters: [Amazon.SSM.MaintenanceWindowFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(windowExecutionId: String, taskId: String, filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.windowExecutionId = windowExecutionId
            self.taskId = taskId
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowExecutionTasks: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionId")
        public var windowExecutionId: String
        @Named("Filters")
        public var filters: [Amazon.SSM.MaintenanceWindowFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(windowExecutionId: String, filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.windowExecutionId = windowExecutionId
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowExecutions: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String
        @Named("Filters")
        public var filters: [Amazon.SSM.MaintenanceWindowFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(windowId: String, filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.windowId = windowId
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowSchedule: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("ResourceType")
        public var resourceType: AmazonSSMContracts1.Request.DescribeMaintenanceWindowSchedule.ResourceType?
        @Named("Filters")
        public var filters: [Amazon.SSM.PatchOrchestratorFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(
            windowId: String? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            resourceType: AmazonSSMContracts1.Request.DescribeMaintenanceWindowSchedule.ResourceType? = nil,
            filters: [Amazon.SSM.PatchOrchestratorFilter]? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.windowId = windowId
            self.targets = targets
            self.resourceType = resourceType
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowTargets: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String
        @Named("Filters")
        public var filters: [Amazon.SSM.MaintenanceWindowFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(windowId: String, filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.windowId = windowId
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowTasks: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String
        @Named("Filters")
        public var filters: [Amazon.SSM.MaintenanceWindowFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(windowId: String, filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.windowId = windowId
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindows: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.MaintenanceWindowFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(filters: [Amazon.SSM.MaintenanceWindowFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowsForTarget: Hashable, Sendable, JSON.Coded {
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]
        @Named("ResourceType")
        public var resourceType: AmazonSSMContracts1.Request.DescribeMaintenanceWindowsForTarget.ResourceType
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(targets: [Amazon.SSM.Target], resourceType: AmazonSSMContracts1.Request.DescribeMaintenanceWindowsForTarget.ResourceType, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.targets = targets
            self.resourceType = resourceType
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeOpsItems: Hashable, Sendable, JSON.Coded {
        @Named("OpsItemFilters")
        public var opsItemFilters: [Amazon.SSM.OpsItemFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(opsItemFilters: [Amazon.SSM.OpsItemFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.opsItemFilters = opsItemFilters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeParameters: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.ParametersFilter]?
        @Named("ParameterFilters")
        public var parameterFilters: [Amazon.SSM.ParameterStringFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?
        @Named("Shared")
        public var shared: Bool?

        public init(
            filters: [Amazon.SSM.ParametersFilter]? = nil,
            parameterFilters: [Amazon.SSM.ParameterStringFilter]? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            shared: Bool? = nil
        ) {
            self.filters = filters
            self.parameterFilters = parameterFilters
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.shared = shared
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribePatchBaselines: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.PatchOrchestratorFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(filters: [Amazon.SSM.PatchOrchestratorFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribePatchGroupState: Hashable, Sendable, JSON.Coded {
        @Named("PatchGroup")
        public var patchGroup: String

        public init(patchGroup: String) {
            self.patchGroup = patchGroup
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribePatchGroups: Hashable, Sendable, JSON.Coded {
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("Filters")
        public var filters: [Amazon.SSM.PatchOrchestratorFilter]?
        @Named("NextToken")
        public var nextToken: String?

        public init(maxResults: Int32? = nil, filters: [Amazon.SSM.PatchOrchestratorFilter]? = nil, nextToken: String? = nil) {
            self.maxResults = maxResults
            self.filters = filters
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribePatchProperties: Hashable, Sendable, JSON.Coded {
        @Named("OperatingSystem")
        public var operatingSystem: AmazonSSMContracts1.Request.DescribePatchProperties.OperatingSystem
        @Named("Property")
        public var property: AmazonSSMContracts1.Request.DescribePatchProperties.Property
        @Named("PatchSet")
        public var patchSet: AmazonSSMContracts1.Request.DescribePatchProperties.PatchSet?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(
            operatingSystem: AmazonSSMContracts1.Request.DescribePatchProperties.OperatingSystem,
            property: AmazonSSMContracts1.Request.DescribePatchProperties.Property,
            patchSet: AmazonSSMContracts1.Request.DescribePatchProperties.PatchSet? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.operatingSystem = operatingSystem
            self.property = property
            self.patchSet = patchSet
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeSessions: Hashable, Sendable, JSON.Coded {
        @Named("State")
        public var state: AmazonSSMContracts1.Request.DescribeSessions.State
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?
        @Named("Filters")
        public var filters: [Amazon.SSM.SessionFilter]?

        public init(state: AmazonSSMContracts1.Request.DescribeSessions.State, maxResults: Int32? = nil, nextToken: String? = nil, filters: [Amazon.SSM.SessionFilter]? = nil) {
            self.state = state
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.filters = filters
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisassociateOpsItemRelatedItem: Hashable, Sendable, JSON.Coded {
        @Named("OpsItemId")
        public var opsItemId: String
        @Named("AssociationId")
        public var associationId: String

        public init(opsItemId: String, associationId: String) {
            self.opsItemId = opsItemId
            self.associationId = associationId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccessToken: Hashable, Sendable, JSON.Coded {
        @Named("AccessRequestId")
        public var accessRequestId: String

        public init(accessRequestId: String) {
            self.accessRequestId = accessRequestId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAutomationExecution: Hashable, Sendable, JSON.Coded {
        @Named("AutomationExecutionId")
        public var automationExecutionId: String

        public init(automationExecutionId: String) {
            self.automationExecutionId = automationExecutionId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCalendarState: Hashable, Sendable, JSON.Coded {
        @Named("CalendarNames")
        public var calendarNames: [String]
        @Named("AtTime")
        public var atTime: String?

        public init(calendarNames: [String], atTime: String? = nil) {
            self.calendarNames = calendarNames
            self.atTime = atTime
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCloudConnector: Hashable, Sendable, JSON.Coded {
        @Named("CloudConnectorId")
        public var cloudConnectorId: String

        public init(cloudConnectorId: String) {
            self.cloudConnectorId = cloudConnectorId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCommandInvocation: Hashable, Sendable, JSON.Coded {
        @Named("CommandId")
        public var commandId: String
        @Named("InstanceId")
        public var instanceId: String
        @Named("PluginName")
        public var pluginName: String?

        public init(commandId: String, instanceId: String, pluginName: String? = nil) {
            self.commandId = commandId
            self.instanceId = instanceId
            self.pluginName = pluginName
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConnectionStatus: Hashable, Sendable, JSON.Coded {
        @Named("Target")
        public var target: String

        public init(target: String) {
            self.target = target
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDefaultPatchBaseline: Hashable, Sendable, JSON.Coded {
        @Named("OperatingSystem")
        public var operatingSystem: AmazonSSMContracts1.Request.GetDefaultPatchBaseline.OperatingSystem?

        public init(operatingSystem: AmazonSSMContracts1.Request.GetDefaultPatchBaseline.OperatingSystem? = nil) {
            self.operatingSystem = operatingSystem
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeployablePatchSnapshotForInstance: Hashable, Sendable, JSON.Coded {
        @Named("InstanceId")
        public var instanceId: String
        @Named("SnapshotId")
        public var snapshotId: String
        @Named("BaselineOverride")
        public var baselineOverride: Amazon.SSM.BaselineOverride?
        @Named("UseS3DualStackEndpoint")
        public var useS3DualStackEndpoint: Bool?

        public init(instanceId: String, snapshotId: String, baselineOverride: Amazon.SSM.BaselineOverride? = nil, useS3DualStackEndpoint: Bool? = nil) {
            self.instanceId = instanceId
            self.snapshotId = snapshotId
            self.baselineOverride = baselineOverride
            self.useS3DualStackEndpoint = useS3DualStackEndpoint
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDocument: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("VersionName")
        public var versionName: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("DocumentFormat")
        public var documentFormat: AmazonSSMContracts1.Request.GetDocument.DocumentFormat?

        public init(name: String, versionName: String? = nil, documentVersion: String? = nil, documentFormat: AmazonSSMContracts1.Request.GetDocument.DocumentFormat? = nil) {
            self.name = name
            self.versionName = versionName
            self.documentVersion = documentVersion
            self.documentFormat = documentFormat
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetExecutionPreview: Hashable, Sendable, JSON.Coded {
        @Named("ExecutionPreviewId")
        public var executionPreviewId: String

        public init(executionPreviewId: String) {
            self.executionPreviewId = executionPreviewId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInventory: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.InventoryFilter]?
        @Named("Aggregators")
        public var aggregators: [Amazon.SSM.InventoryAggregator]?
        @Named("ResultAttributes")
        public var resultAttributes: [Amazon.SSM.ResultAttribute]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(
            filters: [Amazon.SSM.InventoryFilter]? = nil,
            aggregators: [Amazon.SSM.InventoryAggregator]? = nil,
            resultAttributes: [Amazon.SSM.ResultAttribute]? = nil,
            nextToken: String? = nil,
            maxResults: Int32? = nil
        ) {
            self.filters = filters
            self.aggregators = aggregators
            self.resultAttributes = resultAttributes
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInventorySchema: Hashable, Sendable, JSON.Coded {
        @Named("TypeName")
        public var typeName: String?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("Aggregator")
        public var aggregator: Bool?
        @Named("SubType")
        public var subType: Bool?

        public init(typeName: String? = nil, nextToken: String? = nil, maxResults: Int32? = nil, aggregator: Bool? = nil, subType: Bool? = nil) {
            self.typeName = typeName
            self.nextToken = nextToken
            self.maxResults = maxResults
            self.aggregator = aggregator
            self.subType = subType
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMaintenanceWindow: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String

        public init(windowId: String) {
            self.windowId = windowId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMaintenanceWindowExecution: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionId")
        public var windowExecutionId: String

        public init(windowExecutionId: String) {
            self.windowExecutionId = windowExecutionId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMaintenanceWindowExecutionTask: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionId")
        public var windowExecutionId: String
        @Named("TaskId")
        public var taskId: String

        public init(windowExecutionId: String, taskId: String) {
            self.windowExecutionId = windowExecutionId
            self.taskId = taskId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMaintenanceWindowExecutionTaskInvocation: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionId")
        public var windowExecutionId: String
        @Named("TaskId")
        public var taskId: String
        @Named("InvocationId")
        public var invocationId: String

        public init(windowExecutionId: String, taskId: String, invocationId: String) {
            self.windowExecutionId = windowExecutionId
            self.taskId = taskId
            self.invocationId = invocationId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMaintenanceWindowTask: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String
        @Named("WindowTaskId")
        public var windowTaskId: String

        public init(windowId: String, windowTaskId: String) {
            self.windowId = windowId
            self.windowTaskId = windowTaskId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOpsItem: Hashable, Sendable, JSON.Coded {
        @Named("OpsItemId")
        public var opsItemId: String
        @Named("OpsItemArn")
        public var opsItemArn: String?

        public init(opsItemId: String, opsItemArn: String? = nil) {
            self.opsItemId = opsItemId
            self.opsItemArn = opsItemArn
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOpsMetadata: Hashable, Sendable, JSON.Coded {
        @Named("OpsMetadataArn")
        public var opsMetadataArn: String
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(opsMetadataArn: String, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.opsMetadataArn = opsMetadataArn
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOpsSummary: Hashable, Sendable, JSON.Coded {
        @Named("SyncName")
        public var syncName: String?
        @Named("Filters")
        public var filters: [Amazon.SSM.OpsFilter]?
        @Named("Aggregators")
        public var aggregators: [Amazon.SSM.OpsAggregator]?
        @Named("ResultAttributes")
        public var resultAttributes: [Amazon.SSM.OpsResultAttribute]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(
            syncName: String? = nil,
            filters: [Amazon.SSM.OpsFilter]? = nil,
            aggregators: [Amazon.SSM.OpsAggregator]? = nil,
            resultAttributes: [Amazon.SSM.OpsResultAttribute]? = nil,
            nextToken: String? = nil,
            maxResults: Int32? = nil
        ) {
            self.syncName = syncName
            self.filters = filters
            self.aggregators = aggregators
            self.resultAttributes = resultAttributes
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetParameter: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("WithDecryption")
        public var withDecryption: Bool?

        public init(name: String, withDecryption: Bool? = nil) {
            self.name = name
            self.withDecryption = withDecryption
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetParameterHistory: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("WithDecryption")
        public var withDecryption: Bool?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(name: String, withDecryption: Bool? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.name = name
            self.withDecryption = withDecryption
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetParameters: Hashable, Sendable, JSON.Coded {
        @Named("Names")
        public var names: [String]
        @Named("WithDecryption")
        public var withDecryption: Bool?

        public init(names: [String], withDecryption: Bool? = nil) {
            self.names = names
            self.withDecryption = withDecryption
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetParametersByPath: Hashable, Sendable, JSON.Coded {
        @Named("Path")
        public var path: String
        @Named("Recursive")
        public var recursive: Bool?
        @Named("ParameterFilters")
        public var parameterFilters: [Amazon.SSM.ParameterStringFilter]?
        @Named("WithDecryption")
        public var withDecryption: Bool?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(
            path: String,
            recursive: Bool? = nil,
            parameterFilters: [Amazon.SSM.ParameterStringFilter]? = nil,
            withDecryption: Bool? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.path = path
            self.recursive = recursive
            self.parameterFilters = parameterFilters
            self.withDecryption = withDecryption
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPatchBaseline: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String

        public init(baselineId: String) {
            self.baselineId = baselineId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPatchBaselineForPatchGroup: Hashable, Sendable, JSON.Coded {
        @Named("PatchGroup")
        public var patchGroup: String
        @Named("OperatingSystem")
        public var operatingSystem: AmazonSSMContracts1.Request.GetPatchBaselineForPatchGroup.OperatingSystem?

        public init(patchGroup: String, operatingSystem: AmazonSSMContracts1.Request.GetPatchBaselineForPatchGroup.OperatingSystem? = nil) {
            self.patchGroup = patchGroup
            self.operatingSystem = operatingSystem
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetResourcePolicies: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(resourceArn: String, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.resourceArn = resourceArn
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetServiceSetting: Hashable, Sendable, JSON.Coded {
        @Named("SettingId")
        public var settingId: String

        public init(settingId: String) {
            self.settingId = settingId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelParameterVersion: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Labels")
        public var labels: [String]
        @Named("ParameterVersion")
        public var parameterVersion: Int64?

        public init(name: String, labels: [String], parameterVersion: Int64? = nil) {
            self.name = name
            self.labels = labels
            self.parameterVersion = parameterVersion
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAssociationVersions: Hashable, Sendable, JSON.Coded {
        @Named("AssociationId")
        public var associationId: String
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(associationId: String, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.associationId = associationId
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAssociations: Hashable, Sendable, JSON.Coded {
        @Named("AssociationFilterList")
        public var associationFilterList: [Amazon.SSM.AssociationFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(associationFilterList: [Amazon.SSM.AssociationFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.associationFilterList = associationFilterList
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCloudConnectors: Hashable, Sendable, JSON.Coded {
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?
        @Named("Filters")
        public var filters: [Amazon.SSM.CloudConnectorFilter]?

        public init(maxResults: Int32? = nil, nextToken: String? = nil, filters: [Amazon.SSM.CloudConnectorFilter]? = nil) {
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.filters = filters
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCommandInvocations: Hashable, Sendable, JSON.Coded {
        @Named("CommandId")
        public var commandId: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?
        @Named("Filters")
        public var filters: [Amazon.SSM.CommandFilter]?
        @Named("Details")
        public var details: Bool?

        public init(commandId: String? = nil, instanceId: String? = nil, maxResults: Int32? = nil, nextToken: String? = nil, filters: [Amazon.SSM.CommandFilter]? = nil, details: Bool? = nil) {
            self.commandId = commandId
            self.instanceId = instanceId
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.filters = filters
            self.details = details
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCommands: Hashable, Sendable, JSON.Coded {
        @Named("CommandId")
        public var commandId: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?
        @Named("Filters")
        public var filters: [Amazon.SSM.CommandFilter]?

        public init(commandId: String? = nil, instanceId: String? = nil, maxResults: Int32? = nil, nextToken: String? = nil, filters: [Amazon.SSM.CommandFilter]? = nil) {
            self.commandId = commandId
            self.instanceId = instanceId
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.filters = filters
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListComplianceItems: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.ComplianceStringFilter]?
        @Named("ResourceIds")
        public var resourceIds: [String]?
        @Named("ResourceTypes")
        public var resourceTypes: [String]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(filters: [Amazon.SSM.ComplianceStringFilter]? = nil, resourceIds: [String]? = nil, resourceTypes: [String]? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.filters = filters
            self.resourceIds = resourceIds
            self.resourceTypes = resourceTypes
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListComplianceSummaries: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.ComplianceStringFilter]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(filters: [Amazon.SSM.ComplianceStringFilter]? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.filters = filters
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDocumentMetadataHistory: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Metadata")
        public let metadata: AmazonSSMContracts1.Request.ListDocumentMetadataHistory.Metadata
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(name: String, documentVersion: String? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.name = name
            self.documentVersion = documentVersion
            self.nextToken = nextToken
            self.maxResults = maxResults
            self.metadata = .documentReviews
        }

        private init(name: String, metadata: AmazonSSMContracts1.Request.ListDocumentMetadataHistory.Metadata, documentVersion: String?, nextToken: String?, maxResults: Int32?) {
            self.name = name
            self.metadata = metadata
            self.documentVersion = documentVersion
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDocumentVersions: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(name: String, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.name = name
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDocuments: Hashable, Sendable, JSON.Coded {
        @Named("DocumentFilterList")
        public var documentFilterList: [Amazon.SSM.DocumentFilter]?
        @Named("Filters")
        public var filters: [Amazon.SSM.DocumentKeyValuesFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(documentFilterList: [Amazon.SSM.DocumentFilter]? = nil, filters: [Amazon.SSM.DocumentKeyValuesFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.documentFilterList = documentFilterList
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInventoryEntries: Hashable, Sendable, JSON.Coded {
        @Named("InstanceId")
        public var instanceId: String
        @Named("TypeName")
        public var typeName: String
        @Named("Filters")
        public var filters: [Amazon.SSM.InventoryFilter]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(instanceId: String, typeName: String, filters: [Amazon.SSM.InventoryFilter]? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.instanceId = instanceId
            self.typeName = typeName
            self.filters = filters
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNodes: Hashable, Sendable, JSON.Coded {
        @Named("SyncName")
        public var syncName: String?
        @Named("Filters")
        public var filters: [Amazon.SSM.NodeFilter]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(syncName: String? = nil, filters: [Amazon.SSM.NodeFilter]? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.syncName = syncName
            self.filters = filters
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNodesSummary: Hashable, Sendable, JSON.Coded {
        @Named("Aggregators")
        public var aggregators: [Amazon.SSM.NodeAggregator]
        @Named("SyncName")
        public var syncName: String?
        @Named("Filters")
        public var filters: [Amazon.SSM.NodeFilter]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(aggregators: [Amazon.SSM.NodeAggregator], syncName: String? = nil, filters: [Amazon.SSM.NodeFilter]? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.aggregators = aggregators
            self.syncName = syncName
            self.filters = filters
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOpsItemEvents: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.OpsItemEventFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(filters: [Amazon.SSM.OpsItemEventFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOpsItemRelatedItems: Hashable, Sendable, JSON.Coded {
        @Named("OpsItemId")
        public var opsItemId: String?
        @Named("Filters")
        public var filters: [Amazon.SSM.OpsItemRelatedItemsFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(opsItemId: String? = nil, filters: [Amazon.SSM.OpsItemRelatedItemsFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.opsItemId = opsItemId
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOpsMetadata: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.OpsMetadataFilter]?
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(filters: [Amazon.SSM.OpsMetadataFilter]? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.filters = filters
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResourceComplianceSummaries: Hashable, Sendable, JSON.Coded {
        @Named("Filters")
        public var filters: [Amazon.SSM.ComplianceStringFilter]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(filters: [Amazon.SSM.ComplianceStringFilter]? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.filters = filters
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResourceDataSync: Hashable, Sendable, JSON.Coded {
        @Named("SyncType")
        public var syncType: String?
        @Named("NextToken")
        public var nextToken: String?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(syncType: String? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.syncType = syncType
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTagsForResource: Hashable, Sendable, JSON.Coded {
        @Named("ResourceType")
        public var resourceType: AmazonSSMContracts1.Request.ListTagsForResource.ResourceType
        @Named("ResourceId")
        public var resourceId: String

        public init(resourceType: AmazonSSMContracts1.Request.ListTagsForResource.ResourceType, resourceId: String) {
            self.resourceType = resourceType
            self.resourceId = resourceId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifyDocumentPermission: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("PermissionType")
        public let permissionType: AmazonSSMContracts1.Request.ModifyDocumentPermission.PermissionType
        @Named("AccountIdsToAdd")
        public var accountIdsToAdd: [String]?
        @Named("AccountIdsToRemove")
        public var accountIdsToRemove: [String]?
        @Named("SharedDocumentVersion")
        public var sharedDocumentVersion: String?

        public init(name: String, accountIdsToAdd: [String]? = nil, accountIdsToRemove: [String]? = nil, sharedDocumentVersion: String? = nil) {
            self.name = name
            self.accountIdsToAdd = accountIdsToAdd
            self.accountIdsToRemove = accountIdsToRemove
            self.sharedDocumentVersion = sharedDocumentVersion
            self.permissionType = .share
        }

        private init(
            name: String,
            permissionType: AmazonSSMContracts1.Request.ModifyDocumentPermission.PermissionType,
            accountIdsToAdd: [String]?,
            accountIdsToRemove: [String]?,
            sharedDocumentVersion: String?
        ) {
            self.name = name
            self.permissionType = permissionType
            self.accountIdsToAdd = accountIdsToAdd
            self.accountIdsToRemove = accountIdsToRemove
            self.sharedDocumentVersion = sharedDocumentVersion
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutComplianceItems: Hashable, Sendable, JSON.Coded {
        @Named("ResourceId")
        public var resourceId: String
        @Named("ResourceType")
        public var resourceType: String
        @Named("ComplianceType")
        public var complianceType: String
        @Named("ExecutionSummary")
        public var executionSummary: Amazon.SSM.ComplianceExecutionSummary
        @Named("Items")
        public var items: [Amazon.SSM.ComplianceItemEntry]
        @Named("ItemContentHash")
        public var itemContentHash: String?
        @Named("UploadType")
        public var uploadType: AmazonSSMContracts1.Request.PutComplianceItems.UploadType?

        public init(
            resourceId: String,
            resourceType: String,
            complianceType: String,
            executionSummary: Amazon.SSM.ComplianceExecutionSummary,
            items: [Amazon.SSM.ComplianceItemEntry],
            itemContentHash: String? = nil,
            uploadType: AmazonSSMContracts1.Request.PutComplianceItems.UploadType? = nil
        ) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.complianceType = complianceType
            self.executionSummary = executionSummary
            self.items = items
            self.itemContentHash = itemContentHash
            self.uploadType = uploadType
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutInventory: Hashable, Sendable, JSON.Coded {
        @Named("InstanceId")
        public var instanceId: String
        @Named("Items")
        public var items: [Amazon.SSM.InventoryItem]

        public init(instanceId: String, items: [Amazon.SSM.InventoryItem]) {
            self.instanceId = instanceId
            self.items = items
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutParameter: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Value")
        public var value: String
        @Named("Description")
        public var description: String?
        @Named("Type")
        public var type: AmazonSSMContracts1.Request.PutParameter.TypeValue?
        @Named("KeyId")
        public var keyId: String?
        @Named("Overwrite")
        public var overwrite: Bool?
        @Named("AllowedPattern")
        public var allowedPattern: String?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?
        @Named("Tier")
        public var tier: AmazonSSMContracts1.Request.PutParameter.Tier?
        @Named("Policies")
        public var policies: String?
        @Named("DataType")
        public var dataType: String?

        public init(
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
        ) {
            self.name = name
            self.value = value
            self.description = description
            self.type = type
            self.keyId = keyId
            self.overwrite = overwrite
            self.allowedPattern = allowedPattern
            self.tags = tags
            self.tier = tier
            self.policies = policies
            self.dataType = dataType
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String
        @Named("Policy")
        public var policy: String
        @Named("PolicyId")
        public var policyId: String?
        @Named("PolicyHash")
        public var policyHash: String?

        public init(resourceArn: String, policy: String, policyId: String? = nil, policyHash: String? = nil) {
            self.resourceArn = resourceArn
            self.policy = policy
            self.policyId = policyId
            self.policyHash = policyHash
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterDefaultHostManagementConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("PermissionModel")
        public var permissionModel: AmazonSSMContracts1.Request.RegisterDefaultHostManagementConfiguration.PermissionModel
        @Named("RoleArn")
        public var roleArn: String?
        @Named("Overwrite")
        public var overwrite: Bool?

        public init(permissionModel: AmazonSSMContracts1.Request.RegisterDefaultHostManagementConfiguration.PermissionModel, roleArn: String? = nil, overwrite: Bool? = nil) {
            self.permissionModel = permissionModel
            self.roleArn = roleArn
            self.overwrite = overwrite
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterDefaultPatchBaseline: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String

        public init(baselineId: String) {
            self.baselineId = baselineId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterPatchBaselineForPatchGroup: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String
        @Named("PatchGroup")
        public var patchGroup: String

        public init(baselineId: String, patchGroup: String) {
            self.baselineId = baselineId
            self.patchGroup = patchGroup
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterTargetWithMaintenanceWindow: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String
        @Named("ResourceType")
        public var resourceType: AmazonSSMContracts1.Request.RegisterTargetWithMaintenanceWindow.ResourceType
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]
        @Named("OwnerInformation")
        public var ownerInformation: String?
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?
        @Named("ClientToken")
        public var clientToken: String?

        public init(
            windowId: String,
            resourceType: AmazonSSMContracts1.Request.RegisterTargetWithMaintenanceWindow.ResourceType,
            targets: [Amazon.SSM.Target],
            ownerInformation: String? = nil,
            name: String? = nil,
            description: String? = nil,
            clientToken: String? = nil
        ) {
            self.windowId = windowId
            self.resourceType = resourceType
            self.targets = targets
            self.ownerInformation = ownerInformation
            self.name = name
            self.description = description
            self.clientToken = clientToken
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterTaskWithMaintenanceWindow: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String
        @Named("TaskArn")
        public var taskArn: String
        @Named("TaskType")
        public var taskType: AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow.TaskType
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("ServiceRoleArn")
        public var serviceRoleArn: String?
        @Named("TaskParameters")
        public var taskParameters: [String: Amazon.SSM.MaintenanceWindowTaskParameterValueExpression]?
        @Named("TaskInvocationParameters")
        public var taskInvocationParameters: Amazon.SSM.MaintenanceWindowTaskInvocationParameters?
        @Named("Priority")
        public var priority: Int32?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("LoggingInfo")
        public var loggingInfo: Amazon.SSM.LoggingInfo?
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?
        @Named("ClientToken")
        public var clientToken: String?
        @Named("CutoffBehavior")
        public var cutoffBehavior: AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow.CutoffBehavior?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?

        @inline(never)
        public init(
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
        ) {
            self.windowId = windowId
            self.taskArn = taskArn
            self.taskType = taskType
            self.targets = targets
            self.serviceRoleArn = serviceRoleArn
            self.taskParameters = taskParameters
            self.taskInvocationParameters = taskInvocationParameters
            self.priority = priority
            self.maxConcurrency = maxConcurrency
            self.maxErrors = maxErrors
            self.loggingInfo = loggingInfo
            self.name = name
            self.description = description
            self.clientToken = clientToken
            self.cutoffBehavior = cutoffBehavior
            self.alarmConfiguration = alarmConfiguration
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveTagsFromResource: Hashable, Sendable, JSON.Coded {
        @Named("ResourceType")
        public var resourceType: AmazonSSMContracts1.Request.RemoveTagsFromResource.ResourceType
        @Named("ResourceId")
        public var resourceId: String
        @Named("TagKeys")
        public var tagKeys: [String]

        public init(resourceType: AmazonSSMContracts1.Request.RemoveTagsFromResource.ResourceType, resourceId: String, tagKeys: [String]) {
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.tagKeys = tagKeys
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResetServiceSetting: Hashable, Sendable, JSON.Coded {
        @Named("SettingId")
        public var settingId: String

        public init(settingId: String) {
            self.settingId = settingId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResumeSession: Hashable, Sendable, JSON.Coded {
        @Named("SessionId")
        public var sessionId: String

        public init(sessionId: String) {
            self.sessionId = sessionId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendAutomationSignal: Hashable, Sendable, JSON.Coded {
        @Named("AutomationExecutionId")
        public var automationExecutionId: String
        @Named("SignalType")
        public var signalType: AmazonSSMContracts1.Request.SendAutomationSignal.SignalType
        @Named("Payload")
        public var payload: [String: [String]]?

        public init(automationExecutionId: String, signalType: AmazonSSMContracts1.Request.SendAutomationSignal.SignalType, payload: [String: [String]]? = nil) {
            self.automationExecutionId = automationExecutionId
            self.signalType = signalType
            self.payload = payload
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendCommand: Hashable, Sendable, JSON.Coded {
        @Named("DocumentName")
        public var documentName: String
        @Named("InstanceIds")
        public var instanceIds: [String]?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("DocumentHash")
        public var documentHash: String?
        @Named("DocumentHashType")
        public var documentHashType: AmazonSSMContracts1.Request.SendCommand.DocumentHashType?
        @Named("TimeoutSeconds")
        public var timeoutSeconds: Int32?
        @Named("Comment")
        public var comment: String?
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("OutputS3Region")
        public var outputS3Region: String?
        @Named("OutputS3BucketName")
        public var outputS3BucketName: String?
        @Named("OutputS3KeyPrefix")
        public var outputS3KeyPrefix: String?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("ServiceRoleArn")
        public var serviceRoleArn: String?
        @Named("NotificationConfig")
        public var notificationConfig: Amazon.SSM.NotificationConfig?
        @Named("CloudWatchOutputConfig")
        public var cloudWatchOutputConfig: Amazon.SSM.CloudWatchOutputConfig?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?

        public init(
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
        ) {
            self.documentName = documentName
            self.instanceIds = instanceIds
            self.targets = targets
            self.documentVersion = documentVersion
            self.documentHash = documentHash
            self.documentHashType = documentHashType
            self.timeoutSeconds = timeoutSeconds
            self.comment = comment
            self.parameters = parameters
            self.outputS3Region = outputS3Region
            self.outputS3BucketName = outputS3BucketName
            self.outputS3KeyPrefix = outputS3KeyPrefix
            self.maxConcurrency = maxConcurrency
            self.maxErrors = maxErrors
            self.serviceRoleArn = serviceRoleArn
            self.notificationConfig = notificationConfig
            self.cloudWatchOutputConfig = cloudWatchOutputConfig
            self.alarmConfiguration = alarmConfiguration
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartAccessRequest: Hashable, Sendable, JSON.Coded {
        @Named("Reason")
        public var reason: String
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?

        public init(reason: String, targets: [Amazon.SSM.Target], tags: [Amazon.SSM.Tag]? = nil) {
            self.reason = reason
            self.targets = targets
            self.tags = tags
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartAssociationsOnce: Hashable, Sendable, JSON.Coded {
        @Named("AssociationIds")
        public var associationIds: [String]

        public init(associationIds: [String]) {
            self.associationIds = associationIds
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartAutomationExecution: Hashable, Sendable, JSON.Coded {
        @Named("DocumentName")
        public var documentName: String
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("ClientToken")
        public var clientToken: String?
        @Named("Mode")
        public var mode: AmazonSSMContracts1.Request.StartAutomationExecution.Mode?
        @Named("TargetParameterName")
        public var targetParameterName: String?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("TargetMaps")
        public var targetMaps: [[String: [String]]]?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("TargetLocations")
        public var targetLocations: [Amazon.SSM.TargetLocation]?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?
        @Named("TargetLocationsURL")
        public var targetLocationsUrl: String?

        public init(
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
        ) {
            self.documentName = documentName
            self.documentVersion = documentVersion
            self.parameters = parameters
            self.clientToken = clientToken
            self.mode = mode
            self.targetParameterName = targetParameterName
            self.targets = targets
            self.targetMaps = targetMaps
            self.maxConcurrency = maxConcurrency
            self.maxErrors = maxErrors
            self.targetLocations = targetLocations
            self.tags = tags
            self.alarmConfiguration = alarmConfiguration
            self.targetLocationsUrl = targetLocationsUrl
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartChangeRequestExecution: Hashable, Sendable, JSON.Coded {
        @Named("DocumentName")
        public var documentName: String
        @Named("Runbooks")
        public var runbooks: [Amazon.SSM.Runbook]
        @Named("ScheduledTime")
        public var scheduledTime: Double?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("ChangeRequestName")
        public var changeRequestName: String?
        @Named("ClientToken")
        public var clientToken: String?
        @Named("AutoApprove")
        public var autoApprove: Bool?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?
        @Named("ScheduledEndTime")
        public var scheduledEndTime: Double?
        @Named("ChangeDetails")
        public var changeDetails: String?

        public init(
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
        ) {
            self.documentName = documentName
            self.runbooks = runbooks
            self.scheduledTime = scheduledTime
            self.documentVersion = documentVersion
            self.parameters = parameters
            self.changeRequestName = changeRequestName
            self.clientToken = clientToken
            self.autoApprove = autoApprove
            self.tags = tags
            self.scheduledEndTime = scheduledEndTime
            self.changeDetails = changeDetails
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartExecutionPreview: Hashable, Sendable, JSON.Coded {
        @Named("DocumentName")
        public var documentName: String
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("ExecutionInputs")
        public var executionInputs: Amazon.SSM.ExecutionInputs?

        public init(documentName: String, documentVersion: String? = nil, executionInputs: Amazon.SSM.ExecutionInputs? = nil) {
            self.documentName = documentName
            self.documentVersion = documentVersion
            self.executionInputs = executionInputs
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartSession: Hashable, Sendable, JSON.Coded {
        @Named("Target")
        public var target: String
        @Named("DocumentName")
        public var documentName: String?
        @Named("Reason")
        public var reason: String?
        @Named("Parameters")
        public var parameters: [String: [String]]?

        public init(target: String, documentName: String? = nil, reason: String? = nil, parameters: [String: [String]]? = nil) {
            self.target = target
            self.documentName = documentName
            self.reason = reason
            self.parameters = parameters
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopAutomationExecution: Hashable, Sendable, JSON.Coded {
        @Named("AutomationExecutionId")
        public var automationExecutionId: String
        @Named("Type")
        public var type: AmazonSSMContracts1.Request.StopAutomationExecution.TypeValue?

        public init(automationExecutionId: String, type: AmazonSSMContracts1.Request.StopAutomationExecution.TypeValue? = nil) {
            self.automationExecutionId = automationExecutionId
            self.type = type
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminateSession: Hashable, Sendable, JSON.Coded {
        @Named("SessionId")
        public var sessionId: String

        public init(sessionId: String) {
            self.sessionId = sessionId
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlabelParameterVersion: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("ParameterVersion")
        public var parameterVersion: Int64
        @Named("Labels")
        public var labels: [String]

        public init(name: String, parameterVersion: Int64, labels: [String]) {
            self.name = name
            self.parameterVersion = parameterVersion
            self.labels = labels
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAssociation: Hashable, Sendable, JSON.Coded {
        @Named("AssociationId")
        public var associationId: String
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("ScheduleExpression")
        public var scheduleExpression: String?
        @Named("OutputLocation")
        public var outputLocation: Amazon.SSM.InstanceAssociationOutputLocation?
        @Named("Name")
        public var name: String?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("AssociationName")
        public var associationName: String?
        @Named("AssociationVersion")
        public var associationVersion: String?
        @Named("AutomationTargetParameterName")
        public var automationTargetParameterName: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("ComplianceSeverity")
        public var complianceSeverity: AmazonSSMContracts1.Request.UpdateAssociation.ComplianceSeverity?
        @Named("SyncCompliance")
        public var syncCompliance: AmazonSSMContracts1.Request.UpdateAssociation.SyncCompliance?
        @Named("ApplyOnlyAtCronInterval")
        public var applyOnlyAtCronInterval: Bool?
        @Named("CalendarNames")
        public var calendarNames: [String]?
        @Named("TargetLocations")
        public var targetLocations: [Amazon.SSM.TargetLocation]?
        @Named("ScheduleOffset")
        public var scheduleOffset: Int32?
        @Named("Duration")
        public var duration: Int32?
        @Named("TargetMaps")
        public var targetMaps: [[String: [String]]]?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?
        @Named("AssociationDispatchAssumeRole")
        public var associationDispatchAssumeRole: String?

        public init(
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
        ) {
            self.associationId = associationId
            self.parameters = parameters
            self.documentVersion = documentVersion
            self.scheduleExpression = scheduleExpression
            self.outputLocation = outputLocation
            self.name = name
            self.targets = targets
            self.associationName = associationName
            self.associationVersion = associationVersion
            self.automationTargetParameterName = automationTargetParameterName
            self.maxErrors = maxErrors
            self.maxConcurrency = maxConcurrency
            self.complianceSeverity = complianceSeverity
            self.syncCompliance = syncCompliance
            self.applyOnlyAtCronInterval = applyOnlyAtCronInterval
            self.calendarNames = calendarNames
            self.targetLocations = targetLocations
            self.scheduleOffset = scheduleOffset
            self.duration = duration
            self.targetMaps = targetMaps
            self.alarmConfiguration = alarmConfiguration
            self.associationDispatchAssumeRole = associationDispatchAssumeRole
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAssociationStatus: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("InstanceId")
        public var instanceId: String
        @Named("AssociationStatus")
        public var associationStatus: Amazon.SSM.AssociationStatus

        public init(name: String, instanceId: String, associationStatus: Amazon.SSM.AssociationStatus) {
            self.name = name
            self.instanceId = instanceId
            self.associationStatus = associationStatus
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCloudConnector: Hashable, Sendable, JSON.Coded {
        @Named("CloudConnectorId")
        public var cloudConnectorId: String
        @Named("DisplayName")
        public var displayName: String?
        @Named("Configuration")
        public var configuration: Amazon.SSM.CloudConnectorConfiguration?
        @Named("Description")
        public var description: String?

        public init(cloudConnectorId: String, displayName: String? = nil, configuration: Amazon.SSM.CloudConnectorConfiguration? = nil, description: String? = nil) {
            self.cloudConnectorId = cloudConnectorId
            self.displayName = displayName
            self.configuration = configuration
            self.description = description
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDocument: Hashable, Sendable, JSON.Coded {
        @Named("Content")
        public var content: String
        @Named("Name")
        public var name: String
        @Named("Attachments")
        public var attachments: [Amazon.SSM.AttachmentsSource]?
        @Named("DisplayName")
        public var displayName: String?
        @Named("VersionName")
        public var versionName: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("DocumentFormat")
        public var documentFormat: AmazonSSMContracts1.Request.UpdateDocument.DocumentFormat?
        @Named("TargetType")
        public var targetType: String?
        @Named("CloudProviders")
        public var cloudProviders: [AmazonSSMContracts1.Request.UpdateDocument.CloudProviders]?

        public init(
            content: String,
            name: String,
            attachments: [Amazon.SSM.AttachmentsSource]? = nil,
            displayName: String? = nil,
            versionName: String? = nil,
            documentVersion: String? = nil,
            documentFormat: AmazonSSMContracts1.Request.UpdateDocument.DocumentFormat? = nil,
            targetType: String? = nil,
            cloudProviders: [AmazonSSMContracts1.Request.UpdateDocument.CloudProviders]? = nil
        ) {
            self.content = content
            self.name = name
            self.attachments = attachments
            self.displayName = displayName
            self.versionName = versionName
            self.documentVersion = documentVersion
            self.documentFormat = documentFormat
            self.targetType = targetType
            self.cloudProviders = cloudProviders
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDocumentDefaultVersion: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("DocumentVersion")
        public var documentVersion: String

        public init(name: String, documentVersion: String) {
            self.name = name
            self.documentVersion = documentVersion
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDocumentMetadata: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("DocumentReviews")
        public var documentReviews: Amazon.SSM.DocumentReviews
        @Named("DocumentVersion")
        public var documentVersion: String?

        public init(name: String, documentReviews: Amazon.SSM.DocumentReviews, documentVersion: String? = nil) {
            self.name = name
            self.documentReviews = documentReviews
            self.documentVersion = documentVersion
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMaintenanceWindow: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?
        @Named("StartDate")
        public var startDate: String?
        @Named("EndDate")
        public var endDate: String?
        @Named("Schedule")
        public var schedule: String?
        @Named("ScheduleTimezone")
        public var scheduleTimezone: String?
        @Named("ScheduleOffset")
        public var scheduleOffset: Int32?
        @Named("Duration")
        public var duration: Int32?
        @Named("Cutoff")
        public var cutoff: Int32?
        @Named("AllowUnassociatedTargets")
        public var allowUnassociatedTargets: Bool?
        @Named("Enabled")
        public var enabled: Bool?
        @Named("Replace")
        public var replace: Bool?

        public init(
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
        ) {
            self.windowId = windowId
            self.name = name
            self.description = description
            self.startDate = startDate
            self.endDate = endDate
            self.schedule = schedule
            self.scheduleTimezone = scheduleTimezone
            self.scheduleOffset = scheduleOffset
            self.duration = duration
            self.cutoff = cutoff
            self.allowUnassociatedTargets = allowUnassociatedTargets
            self.enabled = enabled
            self.replace = replace
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMaintenanceWindowTarget: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String
        @Named("WindowTargetId")
        public var windowTargetId: String
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("OwnerInformation")
        public var ownerInformation: String?
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?
        @Named("Replace")
        public var replace: Bool?

        public init(
            windowId: String,
            windowTargetId: String,
            targets: [Amazon.SSM.Target]? = nil,
            ownerInformation: String? = nil,
            name: String? = nil,
            description: String? = nil,
            replace: Bool? = nil
        ) {
            self.windowId = windowId
            self.windowTargetId = windowTargetId
            self.targets = targets
            self.ownerInformation = ownerInformation
            self.name = name
            self.description = description
            self.replace = replace
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMaintenanceWindowTask: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String
        @Named("WindowTaskId")
        public var windowTaskId: String
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("TaskArn")
        public var taskArn: String?
        @Named("ServiceRoleArn")
        public var serviceRoleArn: String?
        @Named("TaskParameters")
        public var taskParameters: [String: Amazon.SSM.MaintenanceWindowTaskParameterValueExpression]?
        @Named("TaskInvocationParameters")
        public var taskInvocationParameters: Amazon.SSM.MaintenanceWindowTaskInvocationParameters?
        @Named("Priority")
        public var priority: Int32?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("LoggingInfo")
        public var loggingInfo: Amazon.SSM.LoggingInfo?
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?
        @Named("Replace")
        public var replace: Bool?
        @Named("CutoffBehavior")
        public var cutoffBehavior: AmazonSSMContracts1.Request.UpdateMaintenanceWindowTask.CutoffBehavior?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?

        @inline(never)
        public init(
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
        ) {
            self.windowId = windowId
            self.windowTaskId = windowTaskId
            self.targets = targets
            self.taskArn = taskArn
            self.serviceRoleArn = serviceRoleArn
            self.taskParameters = taskParameters
            self.taskInvocationParameters = taskInvocationParameters
            self.priority = priority
            self.maxConcurrency = maxConcurrency
            self.maxErrors = maxErrors
            self.loggingInfo = loggingInfo
            self.name = name
            self.description = description
            self.replace = replace
            self.cutoffBehavior = cutoffBehavior
            self.alarmConfiguration = alarmConfiguration
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateManagedInstanceRole: Hashable, Sendable, JSON.Coded {
        @Named("InstanceId")
        public var instanceId: String
        @Named("IamRole")
        public var iamRole: String

        public init(instanceId: String, iamRole: String) {
            self.instanceId = instanceId
            self.iamRole = iamRole
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOpsItem: Hashable, Sendable, JSON.Coded {
        @Named("OpsItemId")
        public var opsItemId: String
        @Named("Description")
        public var description: String?
        @Named("OperationalData")
        public var operationalData: [String: Amazon.SSM.OpsItemDataValue]?
        @Named("OperationalDataToDelete")
        public var operationalDataToDelete: [String]?
        @Named("Notifications")
        public var notifications: [Amazon.SSM.OpsItemNotification]?
        @Named("Priority")
        public var priority: Int32?
        @Named("RelatedOpsItems")
        public var relatedOpsItems: [Amazon.SSM.RelatedOpsItem]?
        @Named("Status")
        public var status: AmazonSSMContracts1.Request.UpdateOpsItem.Status?
        @Named("Title")
        public var title: String?
        @Named("Category")
        public var category: String?
        @Named("Severity")
        public var severity: String?
        @Named("ActualStartTime")
        public var actualStartTime: Double?
        @Named("ActualEndTime")
        public var actualEndTime: Double?
        @Named("PlannedStartTime")
        public var plannedStartTime: Double?
        @Named("PlannedEndTime")
        public var plannedEndTime: Double?
        @Named("OpsItemArn")
        public var opsItemArn: String?

        public init(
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
        ) {
            self.opsItemId = opsItemId
            self.description = description
            self.operationalData = operationalData
            self.operationalDataToDelete = operationalDataToDelete
            self.notifications = notifications
            self.priority = priority
            self.relatedOpsItems = relatedOpsItems
            self.status = status
            self.title = title
            self.category = category
            self.severity = severity
            self.actualStartTime = actualStartTime
            self.actualEndTime = actualEndTime
            self.plannedStartTime = plannedStartTime
            self.plannedEndTime = plannedEndTime
            self.opsItemArn = opsItemArn
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOpsMetadata: Hashable, Sendable, JSON.Coded {
        @Named("OpsMetadataArn")
        public var opsMetadataArn: String
        @Named("MetadataToUpdate")
        public var metadataToUpdate: [String: Amazon.SSM.MetadataValue]?
        @Named("KeysToDelete")
        public var keysToDelete: [String]?

        public init(opsMetadataArn: String, metadataToUpdate: [String: Amazon.SSM.MetadataValue]? = nil, keysToDelete: [String]? = nil) {
            self.opsMetadataArn = opsMetadataArn
            self.metadataToUpdate = metadataToUpdate
            self.keysToDelete = keysToDelete
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePatchBaseline: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String
        @Named("Name")
        public var name: String?
        @Named("GlobalFilters")
        public var globalFilters: Amazon.SSM.PatchFilterGroup?
        @Named("ApprovalRules")
        public var approvalRules: Amazon.SSM.PatchRuleGroup?
        @Named("ApprovedPatches")
        public var approvedPatches: [String]?
        @Named("ApprovedPatchesComplianceLevel")
        public var approvedPatchesComplianceLevel: AmazonSSMContracts1.Request.UpdatePatchBaseline.ApprovedPatchesComplianceLevel?
        @Named("ApprovedPatchesEnableNonSecurity")
        public var approvedPatchesEnableNonSecurity: Bool?
        @Named("RejectedPatches")
        public var rejectedPatches: [String]?
        @Named("RejectedPatchesAction")
        public var rejectedPatchesAction: AmazonSSMContracts1.Request.UpdatePatchBaseline.RejectedPatchesAction?
        @Named("Description")
        public var description: String?
        @Named("Sources")
        public var sources: [Amazon.SSM.PatchSource]?
        @Named("AvailableSecurityUpdatesComplianceStatus")
        public var availableSecurityUpdatesComplianceStatus: AmazonSSMContracts1.Request.UpdatePatchBaseline.AvailableSecurityUpdatesComplianceStatus?
        @Named("Replace")
        public var replace: Bool?

        public init(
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
        ) {
            self.baselineId = baselineId
            self.name = name
            self.globalFilters = globalFilters
            self.approvalRules = approvalRules
            self.approvedPatches = approvedPatches
            self.approvedPatchesComplianceLevel = approvedPatchesComplianceLevel
            self.approvedPatchesEnableNonSecurity = approvedPatchesEnableNonSecurity
            self.rejectedPatches = rejectedPatches
            self.rejectedPatchesAction = rejectedPatchesAction
            self.description = description
            self.sources = sources
            self.availableSecurityUpdatesComplianceStatus = availableSecurityUpdatesComplianceStatus
            self.replace = replace
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateResourceDataSync: Hashable, Sendable, JSON.Coded {
        @Named("SyncName")
        public var syncName: String
        @Named("SyncType")
        public var syncType: String
        @Named("SyncSource")
        public var syncSource: Amazon.SSM.ResourceDataSyncSource

        public init(syncName: String, syncType: String, syncSource: Amazon.SSM.ResourceDataSyncSource) {
            self.syncName = syncName
            self.syncType = syncType
            self.syncSource = syncSource
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateServiceSetting: Hashable, Sendable, JSON.Coded {
        @Named("SettingId")
        public var settingId: String
        @Named("SettingValue")
        public var settingValue: String

        public init(settingId: String, settingValue: String) {
            self.settingId = settingId
            self.settingValue = settingValue
        }
    }
}

extension AmazonSSMContracts1.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateCloudConnector: Hashable, Sendable, JSON.Coded {
        @Named("CloudConnectorId")
        public var cloudConnectorId: String
        @Named("MaxResults")
        public var maxResults: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(cloudConnectorId: String, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.cloudConnectorId = cloudConnectorId
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonSSMContracts1.Request.AddTagsToResource.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Document": .document
            case "ManagedInstance": .managedInstance
            case "MaintenanceWindow": .maintenanceWindow
            case "Parameter": .parameter
            case "PatchBaseline": .patchBaseline
            case "OpsItem": .opsItem
            case "OpsMetadata": .opsMetadata
            case "Automation": .automation
            case "Association": .association
            case "CloudConnector": .cloudConnector
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .document: "Document"
        case .managedInstance: "ManagedInstance"
        case .maintenanceWindow: "MaintenanceWindow"
        case .parameter: "Parameter"
        case .patchBaseline: "PatchBaseline"
        case .opsItem: "OpsItem"
        case .opsMetadata: "OpsMetadata"
        case .automation: "Automation"
        case .association: "Association"
        case .cloudConnector: "CloudConnector"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.AddTagsToResource {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case document
        case managedInstance
        case maintenanceWindow
        case parameter
        case patchBaseline
        case opsItem
        case opsMetadata
        case automation
        case association
        case cloudConnector
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.CreateAssociation.ComplianceSeverity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRITICAL": .critical
            case "HIGH": .high
            case "MEDIUM": .medium
            case "LOW": .low
            case "UNSPECIFIED": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "CRITICAL"
        case .high: "HIGH"
        case .medium: "MEDIUM"
        case .low: "LOW"
        case .unspecified: "UNSPECIFIED"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.CreateAssociation.SyncCompliance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.CreateAssociation {
    public enum ComplianceSeverity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case unspecified
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.CreateAssociation {
    public enum SyncCompliance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.CreateAssociation: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "documentVersion": documentVersion as Any,
                "instanceId": instanceId as Any,
                "parameters": parameters.map { _ in "hidden" } as Any,
                "targets": targets as Any,
                "scheduleExpression": scheduleExpression as Any,
                "outputLocation": outputLocation as Any,
                "associationName": associationName as Any,
                "automationTargetParameterName": automationTargetParameterName as Any,
                "maxErrors": maxErrors as Any,
                "maxConcurrency": maxConcurrency as Any,
                "complianceSeverity": complianceSeverity as Any,
                "syncCompliance": syncCompliance as Any,
                "applyOnlyAtCronInterval": applyOnlyAtCronInterval as Any,
                "calendarNames": calendarNames as Any,
                "targetLocations": targetLocations as Any,
                "scheduleOffset": scheduleOffset as Any,
                "duration": duration as Any,
                "targetMaps": targetMaps as Any,
                "tags": tags as Any,
                "alarmConfiguration": alarmConfiguration as Any,
                "associationDispatchAssumeRole": associationDispatchAssumeRole as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSSMContracts1.Request.CreateDocument.DocumentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Command": .command
            case "Policy": .policy
            case "Automation": .automation
            case "Session": .session
            case "Package": .package
            case "ApplicationConfiguration": .applicationConfiguration
            case "ApplicationConfigurationSchema": .applicationConfigurationSchema
            case "DeploymentStrategy": .deploymentStrategy
            case "ChangeCalendar": .changeCalendar
            case "Automation.ChangeTemplate": .automationChangeTemplate
            case "ProblemAnalysis": .problemAnalysis
            case "ProblemAnalysisTemplate": .problemAnalysisTemplate
            case "CloudFormation": .cloudFormation
            case "ConformancePackTemplate": .conformancePackTemplate
            case "QuickSetup": .quickSetup
            case "ManualApprovalPolicy": .manualApprovalPolicy
            case "AutoApprovalPolicy": .autoApprovalPolicy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "Command"
        case .policy: "Policy"
        case .automation: "Automation"
        case .session: "Session"
        case .package: "Package"
        case .applicationConfiguration: "ApplicationConfiguration"
        case .applicationConfigurationSchema: "ApplicationConfigurationSchema"
        case .deploymentStrategy: "DeploymentStrategy"
        case .changeCalendar: "ChangeCalendar"
        case .automationChangeTemplate: "Automation.ChangeTemplate"
        case .problemAnalysis: "ProblemAnalysis"
        case .problemAnalysisTemplate: "ProblemAnalysisTemplate"
        case .cloudFormation: "CloudFormation"
        case .conformancePackTemplate: "ConformancePackTemplate"
        case .quickSetup: "QuickSetup"
        case .manualApprovalPolicy: "ManualApprovalPolicy"
        case .autoApprovalPolicy: "AutoApprovalPolicy"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.CreateDocument.DocumentFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "YAML": .yaml
            case "JSON": .json
            case "TEXT": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yaml: "YAML"
        case .json: "JSON"
        case .text: "TEXT"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.CreateDocument.CloudProviders {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS": .aws
            case "Azure": .azure
            case "GCP": .gcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "AWS"
        case .azure: "Azure"
        case .gcp: "GCP"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.CreateDocument {
    public enum DocumentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case policy
        case automation
        case session
        case package
        case applicationConfiguration
        case applicationConfigurationSchema
        case deploymentStrategy
        case changeCalendar
        case automationChangeTemplate
        case problemAnalysis
        case problemAnalysisTemplate
        case cloudFormation
        case conformancePackTemplate
        case quickSetup
        case manualApprovalPolicy
        case autoApprovalPolicy
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.CreateDocument {
    public enum DocumentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yaml
        case json
        case text
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.CreateDocument {
    public enum CloudProviders: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.CreateMaintenanceWindow: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "schedule": schedule as Any,
                "duration": duration as Any,
                "cutoff": cutoff as Any,
                "allowUnassociatedTargets": allowUnassociatedTargets as Any,
                "description": description.map { _ in "hidden" } as Any,
                "startDate": startDate as Any,
                "endDate": endDate as Any,
                "scheduleTimezone": scheduleTimezone as Any,
                "scheduleOffset": scheduleOffset as Any,
                "clientToken": clientToken as Any,
                "tags": tags as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSSMContracts1.Request.CreatePatchBaseline.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WINDOWS": .windows
            case "AMAZON_LINUX": .amazonLinux
            case "AMAZON_LINUX_2": .amazonLinux2
            case "AMAZON_LINUX_2022": .amazonLinux2022
            case "UBUNTU": .ubuntu
            case "REDHAT_ENTERPRISE_LINUX": .redhatEnterpriseLinux
            case "SUSE": .suse
            case "CENTOS": .centos
            case "ORACLE_LINUX": .oracleLinux
            case "DEBIAN": .debian
            case "MACOS": .macos
            case "RASPBIAN": .raspbian
            case "ROCKY_LINUX": .rockyLinux
            case "ALMA_LINUX": .almaLinux
            case "AMAZON_LINUX_2023": .amazonLinux2023
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "WINDOWS"
        case .amazonLinux: "AMAZON_LINUX"
        case .amazonLinux2: "AMAZON_LINUX_2"
        case .amazonLinux2022: "AMAZON_LINUX_2022"
        case .ubuntu: "UBUNTU"
        case .redhatEnterpriseLinux: "REDHAT_ENTERPRISE_LINUX"
        case .suse: "SUSE"
        case .centos: "CENTOS"
        case .oracleLinux: "ORACLE_LINUX"
        case .debian: "DEBIAN"
        case .macos: "MACOS"
        case .raspbian: "RASPBIAN"
        case .rockyLinux: "ROCKY_LINUX"
        case .almaLinux: "ALMA_LINUX"
        case .amazonLinux2023: "AMAZON_LINUX_2023"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.CreatePatchBaseline.ApprovedPatchesComplianceLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRITICAL": .critical
            case "HIGH": .high
            case "MEDIUM": .medium
            case "LOW": .low
            case "INFORMATIONAL": .informational
            case "UNSPECIFIED": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "CRITICAL"
        case .high: "HIGH"
        case .medium: "MEDIUM"
        case .low: "LOW"
        case .informational: "INFORMATIONAL"
        case .unspecified: "UNSPECIFIED"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.CreatePatchBaseline.RejectedPatchesAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_AS_DEPENDENCY": .allowAsDependency
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAsDependency: "ALLOW_AS_DEPENDENCY"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.CreatePatchBaseline.AvailableSecurityUpdatesComplianceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLIANT": .compliant
            case "NON_COMPLIANT": .nonCompliant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compliant: "COMPLIANT"
        case .nonCompliant: "NON_COMPLIANT"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.CreatePatchBaseline {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case amazonLinux
        case amazonLinux2
        case amazonLinux2022
        case ubuntu
        case redhatEnterpriseLinux
        case suse
        case centos
        case oracleLinux
        case debian
        case macos
        case raspbian
        case rockyLinux
        case almaLinux
        case amazonLinux2023
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.CreatePatchBaseline {
    public enum ApprovedPatchesComplianceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case informational
        case unspecified
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.CreatePatchBaseline {
    public enum RejectedPatchesAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAsDependency
        case block
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.CreatePatchBaseline {
    public enum AvailableSecurityUpdatesComplianceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case nonCompliant
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.DeleteInventory.SchemaDeleteOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DisableSchema": .disableSchema
            case "DeleteSchema": .deleteSchema
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disableSchema: "DisableSchema"
        case .deleteSchema: "DeleteSchema"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.DeleteInventory {
    public enum SchemaDeleteOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disableSchema
        case deleteSchema
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.DeleteResourcePolicy.DeletionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RemoveSharing": .removeSharing
            case "RollbackMigration": .rollbackMigration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .removeSharing: "RemoveSharing"
        case .rollbackMigration: "RollbackMigration"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.DeleteResourcePolicy {
    public enum DeletionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case removeSharing
        case rollbackMigration
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.DescribeDocumentPermission.PermissionType {
    public var description: String { rawValue }
}

extension AmazonSSMContracts1.Request.DescribeDocumentPermission {
    public enum PermissionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case share = "Share"
    }
}

extension AmazonSSMContracts1.Request.DescribeMaintenanceWindowSchedule.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSTANCE": .instance
            case "RESOURCE_GROUP": .resourceGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instance: "INSTANCE"
        case .resourceGroup: "RESOURCE_GROUP"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.DescribeMaintenanceWindowSchedule {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instance
        case resourceGroup
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.DescribeMaintenanceWindowsForTarget.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSTANCE": .instance
            case "RESOURCE_GROUP": .resourceGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instance: "INSTANCE"
        case .resourceGroup: "RESOURCE_GROUP"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.DescribeMaintenanceWindowsForTarget {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instance
        case resourceGroup
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.DescribePatchProperties.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WINDOWS": .windows
            case "AMAZON_LINUX": .amazonLinux
            case "AMAZON_LINUX_2": .amazonLinux2
            case "AMAZON_LINUX_2022": .amazonLinux2022
            case "UBUNTU": .ubuntu
            case "REDHAT_ENTERPRISE_LINUX": .redhatEnterpriseLinux
            case "SUSE": .suse
            case "CENTOS": .centos
            case "ORACLE_LINUX": .oracleLinux
            case "DEBIAN": .debian
            case "MACOS": .macos
            case "RASPBIAN": .raspbian
            case "ROCKY_LINUX": .rockyLinux
            case "ALMA_LINUX": .almaLinux
            case "AMAZON_LINUX_2023": .amazonLinux2023
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "WINDOWS"
        case .amazonLinux: "AMAZON_LINUX"
        case .amazonLinux2: "AMAZON_LINUX_2"
        case .amazonLinux2022: "AMAZON_LINUX_2022"
        case .ubuntu: "UBUNTU"
        case .redhatEnterpriseLinux: "REDHAT_ENTERPRISE_LINUX"
        case .suse: "SUSE"
        case .centos: "CENTOS"
        case .oracleLinux: "ORACLE_LINUX"
        case .debian: "DEBIAN"
        case .macos: "MACOS"
        case .raspbian: "RASPBIAN"
        case .rockyLinux: "ROCKY_LINUX"
        case .almaLinux: "ALMA_LINUX"
        case .amazonLinux2023: "AMAZON_LINUX_2023"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.DescribePatchProperties.Property {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRODUCT": .product
            case "PRODUCT_FAMILY": .productFamily
            case "CLASSIFICATION": .classification
            case "MSRC_SEVERITY": .msrcSeverity
            case "PRIORITY": .priority
            case "SEVERITY": .severity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .product: "PRODUCT"
        case .productFamily: "PRODUCT_FAMILY"
        case .classification: "CLASSIFICATION"
        case .msrcSeverity: "MSRC_SEVERITY"
        case .priority: "PRIORITY"
        case .severity: "SEVERITY"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.DescribePatchProperties.PatchSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OS": .os
            case "APPLICATION": .application
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .os: "OS"
        case .application: "APPLICATION"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.DescribePatchProperties {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case amazonLinux
        case amazonLinux2
        case amazonLinux2022
        case ubuntu
        case redhatEnterpriseLinux
        case suse
        case centos
        case oracleLinux
        case debian
        case macos
        case raspbian
        case rockyLinux
        case almaLinux
        case amazonLinux2023
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.DescribePatchProperties {
    public enum Property: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case product
        case productFamily
        case classification
        case msrcSeverity
        case priority
        case severity
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.DescribePatchProperties {
    public enum PatchSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case os
        case application
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.DescribeSessions.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "History": .history
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .history: "History"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.DescribeSessions {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case history
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.GetDefaultPatchBaseline.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WINDOWS": .windows
            case "AMAZON_LINUX": .amazonLinux
            case "AMAZON_LINUX_2": .amazonLinux2
            case "AMAZON_LINUX_2022": .amazonLinux2022
            case "UBUNTU": .ubuntu
            case "REDHAT_ENTERPRISE_LINUX": .redhatEnterpriseLinux
            case "SUSE": .suse
            case "CENTOS": .centos
            case "ORACLE_LINUX": .oracleLinux
            case "DEBIAN": .debian
            case "MACOS": .macos
            case "RASPBIAN": .raspbian
            case "ROCKY_LINUX": .rockyLinux
            case "ALMA_LINUX": .almaLinux
            case "AMAZON_LINUX_2023": .amazonLinux2023
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "WINDOWS"
        case .amazonLinux: "AMAZON_LINUX"
        case .amazonLinux2: "AMAZON_LINUX_2"
        case .amazonLinux2022: "AMAZON_LINUX_2022"
        case .ubuntu: "UBUNTU"
        case .redhatEnterpriseLinux: "REDHAT_ENTERPRISE_LINUX"
        case .suse: "SUSE"
        case .centos: "CENTOS"
        case .oracleLinux: "ORACLE_LINUX"
        case .debian: "DEBIAN"
        case .macos: "MACOS"
        case .raspbian: "RASPBIAN"
        case .rockyLinux: "ROCKY_LINUX"
        case .almaLinux: "ALMA_LINUX"
        case .amazonLinux2023: "AMAZON_LINUX_2023"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.GetDefaultPatchBaseline {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case amazonLinux
        case amazonLinux2
        case amazonLinux2022
        case ubuntu
        case redhatEnterpriseLinux
        case suse
        case centos
        case oracleLinux
        case debian
        case macos
        case raspbian
        case rockyLinux
        case almaLinux
        case amazonLinux2023
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.GetDocument.DocumentFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "YAML": .yaml
            case "JSON": .json
            case "TEXT": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yaml: "YAML"
        case .json: "JSON"
        case .text: "TEXT"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.GetDocument {
    public enum DocumentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yaml
        case json
        case text
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.GetPatchBaselineForPatchGroup.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WINDOWS": .windows
            case "AMAZON_LINUX": .amazonLinux
            case "AMAZON_LINUX_2": .amazonLinux2
            case "AMAZON_LINUX_2022": .amazonLinux2022
            case "UBUNTU": .ubuntu
            case "REDHAT_ENTERPRISE_LINUX": .redhatEnterpriseLinux
            case "SUSE": .suse
            case "CENTOS": .centos
            case "ORACLE_LINUX": .oracleLinux
            case "DEBIAN": .debian
            case "MACOS": .macos
            case "RASPBIAN": .raspbian
            case "ROCKY_LINUX": .rockyLinux
            case "ALMA_LINUX": .almaLinux
            case "AMAZON_LINUX_2023": .amazonLinux2023
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "WINDOWS"
        case .amazonLinux: "AMAZON_LINUX"
        case .amazonLinux2: "AMAZON_LINUX_2"
        case .amazonLinux2022: "AMAZON_LINUX_2022"
        case .ubuntu: "UBUNTU"
        case .redhatEnterpriseLinux: "REDHAT_ENTERPRISE_LINUX"
        case .suse: "SUSE"
        case .centos: "CENTOS"
        case .oracleLinux: "ORACLE_LINUX"
        case .debian: "DEBIAN"
        case .macos: "MACOS"
        case .raspbian: "RASPBIAN"
        case .rockyLinux: "ROCKY_LINUX"
        case .almaLinux: "ALMA_LINUX"
        case .amazonLinux2023: "AMAZON_LINUX_2023"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.GetPatchBaselineForPatchGroup {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case amazonLinux
        case amazonLinux2
        case amazonLinux2022
        case ubuntu
        case redhatEnterpriseLinux
        case suse
        case centos
        case oracleLinux
        case debian
        case macos
        case raspbian
        case rockyLinux
        case almaLinux
        case amazonLinux2023
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.ListDocumentMetadataHistory.Metadata {
    public var description: String { rawValue }
}

extension AmazonSSMContracts1.Request.ListDocumentMetadataHistory {
    public enum Metadata: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case documentReviews = "DocumentReviews"
    }
}

extension AmazonSSMContracts1.Request.ListTagsForResource.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Document": .document
            case "ManagedInstance": .managedInstance
            case "MaintenanceWindow": .maintenanceWindow
            case "Parameter": .parameter
            case "PatchBaseline": .patchBaseline
            case "OpsItem": .opsItem
            case "OpsMetadata": .opsMetadata
            case "Automation": .automation
            case "Association": .association
            case "CloudConnector": .cloudConnector
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .document: "Document"
        case .managedInstance: "ManagedInstance"
        case .maintenanceWindow: "MaintenanceWindow"
        case .parameter: "Parameter"
        case .patchBaseline: "PatchBaseline"
        case .opsItem: "OpsItem"
        case .opsMetadata: "OpsMetadata"
        case .automation: "Automation"
        case .association: "Association"
        case .cloudConnector: "CloudConnector"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.ListTagsForResource {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case document
        case managedInstance
        case maintenanceWindow
        case parameter
        case patchBaseline
        case opsItem
        case opsMetadata
        case automation
        case association
        case cloudConnector
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.ModifyDocumentPermission.PermissionType {
    public var description: String { rawValue }
}

extension AmazonSSMContracts1.Request.ModifyDocumentPermission {
    public enum PermissionType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case share = "Share"
    }
}

extension AmazonSSMContracts1.Request.PutComplianceItems.UploadType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETE": .complete
            case "PARTIAL": .partial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "COMPLETE"
        case .partial: "PARTIAL"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.PutComplianceItems {
    public enum UploadType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case partial
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.PutParameter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "String": .string
            case "StringList": .stringList
            case "SecureString": .secureString
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "String"
        case .stringList: "StringList"
        case .secureString: "SecureString"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.PutParameter.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard": .standard
            case "Advanced": .advanced
            case "Intelligent-Tiering": .intelligentTiering
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "Standard"
        case .advanced: "Advanced"
        case .intelligentTiering: "Intelligent-Tiering"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.PutParameter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case stringList
        case secureString
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.PutParameter {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case advanced
        case intelligentTiering
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.PutParameter: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "value": "hidden",
                "description": description as Any,
                "type": type as Any,
                "keyId": keyId as Any,
                "overwrite": overwrite as Any,
                "allowedPattern": allowedPattern as Any,
                "tags": tags as Any,
                "tier": tier as Any,
                "policies": policies as Any,
                "dataType": dataType as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSSMContracts1.Request.RegisterDefaultHostManagementConfiguration.PermissionModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_MANAGED": .serviceManaged
            case "SELF_MANAGED": .selfManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceManaged: "SERVICE_MANAGED"
        case .selfManaged: "SELF_MANAGED"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.RegisterDefaultHostManagementConfiguration {
    public enum PermissionModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceManaged
        case selfManaged
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.RegisterTargetWithMaintenanceWindow.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSTANCE": .instance
            case "RESOURCE_GROUP": .resourceGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instance: "INSTANCE"
        case .resourceGroup: "RESOURCE_GROUP"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.RegisterTargetWithMaintenanceWindow {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instance
        case resourceGroup
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.RegisterTargetWithMaintenanceWindow: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowId": windowId as Any,
                "resourceType": resourceType as Any,
                "targets": targets as Any,
                "ownerInformation": ownerInformation.map { _ in "hidden" } as Any,
                "name": name as Any,
                "description": description.map { _ in "hidden" } as Any,
                "clientToken": clientToken as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow.TaskType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUN_COMMAND": .runCommand
            case "AUTOMATION": .automation
            case "STEP_FUNCTIONS": .stepFunctions
            case "LAMBDA": .lambda
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runCommand: "RUN_COMMAND"
        case .automation: "AUTOMATION"
        case .stepFunctions: "STEP_FUNCTIONS"
        case .lambda: "LAMBDA"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow.CutoffBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTINUE_TASK": .continueTask
            case "CANCEL_TASK": .cancelTask
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .continueTask: "CONTINUE_TASK"
        case .cancelTask: "CANCEL_TASK"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow {
    public enum TaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runCommand
        case automation
        case stepFunctions
        case lambda
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow {
    public enum CutoffBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case continueTask
        case cancelTask
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowId": windowId as Any,
                "taskArn": taskArn as Any,
                "taskType": taskType as Any,
                "targets": targets as Any,
                "serviceRoleArn": serviceRoleArn as Any,
                "taskParameters": taskParameters.map { _ in "hidden" } as Any,
                "taskInvocationParameters": taskInvocationParameters as Any,
                "priority": priority as Any,
                "maxConcurrency": maxConcurrency as Any,
                "maxErrors": maxErrors as Any,
                "loggingInfo": loggingInfo as Any,
                "name": name as Any,
                "description": description.map { _ in "hidden" } as Any,
                "clientToken": clientToken as Any,
                "cutoffBehavior": cutoffBehavior as Any,
                "alarmConfiguration": alarmConfiguration as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSSMContracts1.Request.RemoveTagsFromResource.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Document": .document
            case "ManagedInstance": .managedInstance
            case "MaintenanceWindow": .maintenanceWindow
            case "Parameter": .parameter
            case "PatchBaseline": .patchBaseline
            case "OpsItem": .opsItem
            case "OpsMetadata": .opsMetadata
            case "Automation": .automation
            case "Association": .association
            case "CloudConnector": .cloudConnector
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .document: "Document"
        case .managedInstance: "ManagedInstance"
        case .maintenanceWindow: "MaintenanceWindow"
        case .parameter: "Parameter"
        case .patchBaseline: "PatchBaseline"
        case .opsItem: "OpsItem"
        case .opsMetadata: "OpsMetadata"
        case .automation: "Automation"
        case .association: "Association"
        case .cloudConnector: "CloudConnector"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.RemoveTagsFromResource {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case document
        case managedInstance
        case maintenanceWindow
        case parameter
        case patchBaseline
        case opsItem
        case opsMetadata
        case automation
        case association
        case cloudConnector
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.SendAutomationSignal.SignalType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Approve": .approve
            case "Reject": .reject
            case "StartStep": .startStep
            case "StopStep": .stopStep
            case "Resume": .resume
            case "Revoke": .revoke
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approve: "Approve"
        case .reject: "Reject"
        case .startStep: "StartStep"
        case .stopStep: "StopStep"
        case .resume: "Resume"
        case .revoke: "Revoke"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.SendAutomationSignal {
    public enum SignalType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approve
        case reject
        case startStep
        case stopStep
        case resume
        case revoke
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.SendCommand.DocumentHashType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Sha256": .sha256
            case "Sha1": .sha1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sha256: "Sha256"
        case .sha1: "Sha1"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.SendCommand {
    public enum DocumentHashType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha256
        case sha1
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.SendCommand: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "documentName": documentName as Any,
                "instanceIds": instanceIds as Any,
                "targets": targets as Any,
                "documentVersion": documentVersion as Any,
                "documentHash": documentHash as Any,
                "documentHashType": documentHashType as Any,
                "timeoutSeconds": timeoutSeconds as Any,
                "comment": comment as Any,
                "parameters": parameters.map { _ in "hidden" } as Any,
                "outputS3Region": outputS3Region as Any,
                "outputS3BucketName": outputS3BucketName as Any,
                "outputS3KeyPrefix": outputS3KeyPrefix as Any,
                "maxConcurrency": maxConcurrency as Any,
                "maxErrors": maxErrors as Any,
                "serviceRoleArn": serviceRoleArn as Any,
                "notificationConfig": notificationConfig as Any,
                "cloudWatchOutputConfig": cloudWatchOutputConfig as Any,
                "alarmConfiguration": alarmConfiguration as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSSMContracts1.Request.StartAutomationExecution.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Auto": .auto
            case "Interactive": .interactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "Auto"
        case .interactive: "Interactive"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.StartAutomationExecution {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case interactive
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.StopAutomationExecution.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Complete": .complete
            case "Cancel": .cancel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "Complete"
        case .cancel: "Cancel"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.StopAutomationExecution {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case cancel
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.UpdateAssociation.ComplianceSeverity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRITICAL": .critical
            case "HIGH": .high
            case "MEDIUM": .medium
            case "LOW": .low
            case "UNSPECIFIED": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "CRITICAL"
        case .high: "HIGH"
        case .medium: "MEDIUM"
        case .low: "LOW"
        case .unspecified: "UNSPECIFIED"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.UpdateAssociation.SyncCompliance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.UpdateAssociation {
    public enum ComplianceSeverity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case unspecified
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.UpdateAssociation {
    public enum SyncCompliance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.UpdateAssociation: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "associationId": associationId as Any,
                "parameters": parameters.map { _ in "hidden" } as Any,
                "documentVersion": documentVersion as Any,
                "scheduleExpression": scheduleExpression as Any,
                "outputLocation": outputLocation as Any,
                "name": name as Any,
                "targets": targets as Any,
                "associationName": associationName as Any,
                "associationVersion": associationVersion as Any,
                "automationTargetParameterName": automationTargetParameterName as Any,
                "maxErrors": maxErrors as Any,
                "maxConcurrency": maxConcurrency as Any,
                "complianceSeverity": complianceSeverity as Any,
                "syncCompliance": syncCompliance as Any,
                "applyOnlyAtCronInterval": applyOnlyAtCronInterval as Any,
                "calendarNames": calendarNames as Any,
                "targetLocations": targetLocations as Any,
                "scheduleOffset": scheduleOffset as Any,
                "duration": duration as Any,
                "targetMaps": targetMaps as Any,
                "alarmConfiguration": alarmConfiguration as Any,
                "associationDispatchAssumeRole": associationDispatchAssumeRole as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSSMContracts1.Request.UpdateDocument.DocumentFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "YAML": .yaml
            case "JSON": .json
            case "TEXT": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yaml: "YAML"
        case .json: "JSON"
        case .text: "TEXT"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.UpdateDocument.CloudProviders {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS": .aws
            case "Azure": .azure
            case "GCP": .gcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "AWS"
        case .azure: "Azure"
        case .gcp: "GCP"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.UpdateDocument {
    public enum DocumentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yaml
        case json
        case text
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.UpdateDocument {
    public enum CloudProviders: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.UpdateMaintenanceWindow: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowId": windowId as Any,
                "name": name as Any,
                "description": description.map { _ in "hidden" } as Any,
                "startDate": startDate as Any,
                "endDate": endDate as Any,
                "schedule": schedule as Any,
                "scheduleTimezone": scheduleTimezone as Any,
                "scheduleOffset": scheduleOffset as Any,
                "duration": duration as Any,
                "cutoff": cutoff as Any,
                "allowUnassociatedTargets": allowUnassociatedTargets as Any,
                "enabled": enabled as Any,
                "replace": replace as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSSMContracts1.Request.UpdateMaintenanceWindowTarget: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowId": windowId as Any,
                "windowTargetId": windowTargetId as Any,
                "targets": targets as Any,
                "ownerInformation": ownerInformation.map { _ in "hidden" } as Any,
                "name": name as Any,
                "description": description.map { _ in "hidden" } as Any,
                "replace": replace as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSSMContracts1.Request.UpdateMaintenanceWindowTask.CutoffBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTINUE_TASK": .continueTask
            case "CANCEL_TASK": .cancelTask
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .continueTask: "CONTINUE_TASK"
        case .cancelTask: "CANCEL_TASK"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.UpdateMaintenanceWindowTask {
    public enum CutoffBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case continueTask
        case cancelTask
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.UpdateMaintenanceWindowTask: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowId": windowId as Any,
                "windowTaskId": windowTaskId as Any,
                "targets": targets as Any,
                "taskArn": taskArn as Any,
                "serviceRoleArn": serviceRoleArn as Any,
                "taskParameters": taskParameters.map { _ in "hidden" } as Any,
                "taskInvocationParameters": taskInvocationParameters as Any,
                "priority": priority as Any,
                "maxConcurrency": maxConcurrency as Any,
                "maxErrors": maxErrors as Any,
                "loggingInfo": loggingInfo as Any,
                "name": name as Any,
                "description": description.map { _ in "hidden" } as Any,
                "replace": replace as Any,
                "cutoffBehavior": cutoffBehavior as Any,
                "alarmConfiguration": alarmConfiguration as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSSMContracts1.Request.UpdateOpsItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Open": .open
            case "InProgress": .inProgress
            case "Resolved": .resolved
            case "Pending": .pending
            case "TimedOut": .timedOut
            case "Cancelling": .cancelling
            case "Cancelled": .cancelled
            case "Failed": .failed
            case "CompletedWithSuccess": .completedWithSuccess
            case "CompletedWithFailure": .completedWithFailure
            case "Scheduled": .scheduled
            case "RunbookInProgress": .runbookInProgress
            case "PendingChangeCalendarOverride": .pendingChangeCalendarOverride
            case "ChangeCalendarOverrideApproved": .changeCalendarOverrideApproved
            case "ChangeCalendarOverrideRejected": .changeCalendarOverrideRejected
            case "PendingApproval": .pendingApproval
            case "Approved": .approved
            case "Revoked": .revoked
            case "Rejected": .rejected
            case "Closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "Open"
        case .inProgress: "InProgress"
        case .resolved: "Resolved"
        case .pending: "Pending"
        case .timedOut: "TimedOut"
        case .cancelling: "Cancelling"
        case .cancelled: "Cancelled"
        case .failed: "Failed"
        case .completedWithSuccess: "CompletedWithSuccess"
        case .completedWithFailure: "CompletedWithFailure"
        case .scheduled: "Scheduled"
        case .runbookInProgress: "RunbookInProgress"
        case .pendingChangeCalendarOverride: "PendingChangeCalendarOverride"
        case .changeCalendarOverrideApproved: "ChangeCalendarOverrideApproved"
        case .changeCalendarOverrideRejected: "ChangeCalendarOverrideRejected"
        case .pendingApproval: "PendingApproval"
        case .approved: "Approved"
        case .revoked: "Revoked"
        case .rejected: "Rejected"
        case .closed: "Closed"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.UpdateOpsItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case inProgress
        case resolved
        case pending
        case timedOut
        case cancelling
        case cancelled
        case failed
        case completedWithSuccess
        case completedWithFailure
        case scheduled
        case runbookInProgress
        case pendingChangeCalendarOverride
        case changeCalendarOverrideApproved
        case changeCalendarOverrideRejected
        case pendingApproval
        case approved
        case revoked
        case rejected
        case closed
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.UpdatePatchBaseline.ApprovedPatchesComplianceLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRITICAL": .critical
            case "HIGH": .high
            case "MEDIUM": .medium
            case "LOW": .low
            case "INFORMATIONAL": .informational
            case "UNSPECIFIED": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "CRITICAL"
        case .high: "HIGH"
        case .medium: "MEDIUM"
        case .low: "LOW"
        case .informational: "INFORMATIONAL"
        case .unspecified: "UNSPECIFIED"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.UpdatePatchBaseline.RejectedPatchesAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_AS_DEPENDENCY": .allowAsDependency
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAsDependency: "ALLOW_AS_DEPENDENCY"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.UpdatePatchBaseline.AvailableSecurityUpdatesComplianceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLIANT": .compliant
            case "NON_COMPLIANT": .nonCompliant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compliant: "COMPLIANT"
        case .nonCompliant: "NON_COMPLIANT"
        case .other(let value): value
        }
    }
}

extension AmazonSSMContracts1.Request.UpdatePatchBaseline {
    public enum ApprovedPatchesComplianceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case informational
        case unspecified
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.UpdatePatchBaseline {
    public enum RejectedPatchesAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAsDependency
        case block
        case other(String)
    }
}

extension AmazonSSMContracts1.Request.UpdatePatchBaseline {
    public enum AvailableSecurityUpdatesComplianceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case nonCompliant
        case other(String)
    }
}
