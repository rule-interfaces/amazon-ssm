import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Association: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("AssociationId")
        public var associationId: String?
        @Named("AssociationVersion")
        public var associationVersion: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("LastExecutionDate")
        public var lastExecutionDate: Double?
        @Named("Overview")
        public var overview: Amazon.SSM.AssociationOverview?
        @Named("ScheduleExpression")
        public var scheduleExpression: String?
        @Named("AssociationName")
        public var associationName: String?
        @Named("ScheduleOffset")
        public var scheduleOffset: Int32?
        @Named("Duration")
        public var duration: Int32?
        @Named("TargetMaps")
        public var targetMaps: [[String: [String]]]?

        public init(
            name: String? = nil,
            instanceId: String? = nil,
            associationId: String? = nil,
            associationVersion: String? = nil,
            documentVersion: String? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            lastExecutionDate: Double? = nil,
            overview: Amazon.SSM.AssociationOverview? = nil,
            scheduleExpression: String? = nil,
            associationName: String? = nil,
            scheduleOffset: Int32? = nil,
            duration: Int32? = nil,
            targetMaps: [[String: [String]]]? = nil
        ) {
            self.name = name
            self.instanceId = instanceId
            self.associationId = associationId
            self.associationVersion = associationVersion
            self.documentVersion = documentVersion
            self.targets = targets
            self.lastExecutionDate = lastExecutionDate
            self.overview = overview
            self.scheduleExpression = scheduleExpression
            self.associationName = associationName
            self.scheduleOffset = scheduleOffset
            self.duration = duration
            self.targetMaps = targetMaps
        }
    }
}
