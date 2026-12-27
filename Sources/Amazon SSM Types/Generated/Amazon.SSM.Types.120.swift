import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResourceComplianceSummariesResult: Hashable, Sendable, JSON.Coded {
        @Named("ResourceComplianceSummaryItems")
        public var resourceComplianceSummaryItems: [Amazon.SSM.ResourceComplianceSummaryItem]?
        @Named("NextToken")
        public var nextToken: String?

        public init(resourceComplianceSummaryItems: [Amazon.SSM.ResourceComplianceSummaryItem]? = nil, nextToken: String? = nil) {
            self.resourceComplianceSummaryItems = resourceComplianceSummaryItems
            self.nextToken = nextToken
        }
    }
}
