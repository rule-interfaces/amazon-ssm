import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationOverview: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: String?
        @Named("DetailedStatus")
        public var detailedStatus: String?
        @Named("AssociationStatusAggregatedCount")
        public var associationStatusAggregatedCount: [String: Int32]?

        public init(status: String? = nil, detailedStatus: String? = nil, associationStatusAggregatedCount: [String: Int32]? = nil) {
            self.status = status
            self.detailedStatus = detailedStatus
            self.associationStatusAggregatedCount = associationStatusAggregatedCount
        }
    }
}
