import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeOpsItemsResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextToken")
        public var nextToken: String?
        @Named("OpsItemSummaries")
        public var opsItemSummaries: [Amazon.SSM.OpsItemSummary]?

        public init(nextToken: String? = nil, opsItemSummaries: [Amazon.SSM.OpsItemSummary]? = nil) {
            self.nextToken = nextToken
            self.opsItemSummaries = opsItemSummaries
        }
    }
}
