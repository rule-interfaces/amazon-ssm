import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryDeletionSummaryItem: Hashable, Sendable, JSON.Coded {
        @Named("Version")
        public var version: String?
        @Named("Count")
        public var count: Int32?
        @Named("RemainingCount")
        public var remainingCount: Int32?

        public init(version: String? = nil, count: Int32? = nil, remainingCount: Int32? = nil) {
            self.version = version
            self.count = count
            self.remainingCount = remainingCount
        }
    }
}
