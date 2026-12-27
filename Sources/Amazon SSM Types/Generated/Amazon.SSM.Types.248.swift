import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceAggregatedAssociationOverview: Hashable, Sendable, JSON.Coded {
        @Named("DetailedStatus")
        public var detailedStatus: String?
        @Named("InstanceAssociationStatusAggregatedCount")
        public var instanceAssociationStatusAggregatedCount: [String: Int32]?

        public init(detailedStatus: String? = nil, instanceAssociationStatusAggregatedCount: [String: Int32]? = nil) {
            self.detailedStatus = detailedStatus
            self.instanceAssociationStatusAggregatedCount = instanceAssociationStatusAggregatedCount
        }
    }
}
