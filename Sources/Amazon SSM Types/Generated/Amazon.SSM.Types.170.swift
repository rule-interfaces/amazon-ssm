import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationExecution: Hashable, Sendable, JSON.Coded {
        @Named("AssociationId")
        public var associationId: String?
        @Named("AssociationVersion")
        public var associationVersion: String?
        @Named("ExecutionId")
        public var executionId: String?
        @Named("Status")
        public var status: String?
        @Named("DetailedStatus")
        public var detailedStatus: String?
        @Named("CreatedTime")
        public var createdTime: Double?
        @Named("LastExecutionDate")
        public var lastExecutionDate: Double?
        @Named("ResourceCountByStatus")
        public var resourceCountByStatus: String?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?
        @Named("TriggeredAlarms")
        public var triggeredAlarms: [Amazon.SSM.AlarmStateInformation]?

        public init(
            associationId: String? = nil,
            associationVersion: String? = nil,
            executionId: String? = nil,
            status: String? = nil,
            detailedStatus: String? = nil,
            createdTime: Double? = nil,
            lastExecutionDate: Double? = nil,
            resourceCountByStatus: String? = nil,
            alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil,
            triggeredAlarms: [Amazon.SSM.AlarmStateInformation]? = nil
        ) {
            self.associationId = associationId
            self.associationVersion = associationVersion
            self.executionId = executionId
            self.status = status
            self.detailedStatus = detailedStatus
            self.createdTime = createdTime
            self.lastExecutionDate = lastExecutionDate
            self.resourceCountByStatus = resourceCountByStatus
            self.alarmConfiguration = alarmConfiguration
            self.triggeredAlarms = triggeredAlarms
        }
    }
}
