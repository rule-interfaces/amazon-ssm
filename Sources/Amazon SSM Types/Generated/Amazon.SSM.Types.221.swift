import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsItemEventSummary: Hashable, Sendable, JSON.Coded {
        @Named("OpsItemId")
        public var opsItemId: String?
        @Named("EventId")
        public var eventId: String?
        @Named("Source")
        public var source: String?
        @Named("DetailType")
        public var detailType: String?
        @Named("Detail")
        public var detail: String?
        @Named("CreatedBy")
        public var createdBy: Amazon.SSM.OpsItemIdentity?
        @Named("CreatedTime")
        public var createdTime: Double?

        public init(
            opsItemId: String? = nil,
            eventId: String? = nil,
            source: String? = nil,
            detailType: String? = nil,
            detail: String? = nil,
            createdBy: Amazon.SSM.OpsItemIdentity? = nil,
            createdTime: Double? = nil
        ) {
            self.opsItemId = opsItemId
            self.eventId = eventId
            self.source = source
            self.detailType = detailType
            self.detail = detail
            self.createdBy = createdBy
            self.createdTime = createdTime
        }
    }
}
