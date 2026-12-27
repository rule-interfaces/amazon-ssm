import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationExecutionTarget: Hashable, Sendable, JSON.Coded {
        @Named("AssociationId")
        public var associationId: String?
        @Named("AssociationVersion")
        public var associationVersion: String?
        @Named("ExecutionId")
        public var executionId: String?
        @Named("ResourceId")
        public var resourceId: String?
        @Named("ResourceType")
        public var resourceType: String?
        @Named("Status")
        public var status: String?
        @Named("DetailedStatus")
        public var detailedStatus: String?
        @Named("LastExecutionDate")
        public var lastExecutionDate: Double?
        @Named("OutputSource")
        public var outputSource: Amazon.SSM.OutputSource?

        public init(
            associationId: String? = nil,
            associationVersion: String? = nil,
            executionId: String? = nil,
            resourceId: String? = nil,
            resourceType: String? = nil,
            status: String? = nil,
            detailedStatus: String? = nil,
            lastExecutionDate: Double? = nil,
            outputSource: Amazon.SSM.OutputSource? = nil
        ) {
            self.associationId = associationId
            self.associationVersion = associationVersion
            self.executionId = executionId
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.status = status
            self.detailedStatus = detailedStatus
            self.lastExecutionDate = lastExecutionDate
            self.outputSource = outputSource
        }
    }
}
