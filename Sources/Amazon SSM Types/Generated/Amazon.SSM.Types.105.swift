import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListComplianceSummariesResult: Hashable, Sendable, JSON.Coded {
        @Named("ComplianceSummaryItems")
        public var complianceSummaryItems: [Amazon.SSM.ComplianceSummaryItem]?
        @Named("NextToken")
        public var nextToken: String?

        public init(complianceSummaryItems: [Amazon.SSM.ComplianceSummaryItem]? = nil, nextToken: String? = nil) {
            self.complianceSummaryItems = complianceSummaryItems
            self.nextToken = nextToken
        }
    }
}
