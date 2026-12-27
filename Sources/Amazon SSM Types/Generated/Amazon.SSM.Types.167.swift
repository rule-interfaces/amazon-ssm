import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryDeletionSummary: Hashable, Sendable, JSON.Coded {
        @Named("TotalCount")
        public var totalCount: Int32?
        @Named("RemainingCount")
        public var remainingCount: Int32?
        @Named("SummaryItems")
        public var summaryItems: [Amazon.SSM.InventoryDeletionSummaryItem]?

        public init(totalCount: Int32? = nil, remainingCount: Int32? = nil, summaryItems: [Amazon.SSM.InventoryDeletionSummaryItem]? = nil) {
            self.totalCount = totalCount
            self.remainingCount = remainingCount
            self.summaryItems = summaryItems
        }
    }
}
