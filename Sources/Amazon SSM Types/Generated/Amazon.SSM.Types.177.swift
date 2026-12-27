import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceAssociationStatusInfo: Hashable, Sendable, JSON.Coded {
        @Named("AssociationId")
        public var associationId: String?
        @Named("Name")
        public var name: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("AssociationVersion")
        public var associationVersion: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("ExecutionDate")
        public var executionDate: Double?
        @Named("Status")
        public var status: String?
        @Named("DetailedStatus")
        public var detailedStatus: String?
        @Named("ExecutionSummary")
        public var executionSummary: String?
        @Named("ErrorCode")
        public var errorCode: String?
        @Named("OutputUrl")
        public var outputUrl: Amazon.SSM.InstanceAssociationOutputUrl?
        @Named("AssociationName")
        public var associationName: String?

        public init(
            associationId: String? = nil,
            name: String? = nil,
            documentVersion: String? = nil,
            associationVersion: String? = nil,
            instanceId: String? = nil,
            executionDate: Double? = nil,
            status: String? = nil,
            detailedStatus: String? = nil,
            executionSummary: String? = nil,
            errorCode: String? = nil,
            outputUrl: Amazon.SSM.InstanceAssociationOutputUrl? = nil,
            associationName: String? = nil
        ) {
            self.associationId = associationId
            self.name = name
            self.documentVersion = documentVersion
            self.associationVersion = associationVersion
            self.instanceId = instanceId
            self.executionDate = executionDate
            self.status = status
            self.detailedStatus = detailedStatus
            self.executionSummary = executionSummary
            self.errorCode = errorCode
            self.outputUrl = outputUrl
            self.associationName = associationName
        }
    }
}
