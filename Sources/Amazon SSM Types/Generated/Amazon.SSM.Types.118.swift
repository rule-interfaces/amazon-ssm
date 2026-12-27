import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOpsItemRelatedItemsResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextToken")
        public var nextToken: String?
        @Named("Summaries")
        public var summaries: [Amazon.SSM.OpsItemRelatedItemSummary]?

        public init(nextToken: String? = nil, summaries: [Amazon.SSM.OpsItemRelatedItemSummary]? = nil) {
            self.nextToken = nextToken
            self.summaries = summaries
        }
    }
}
