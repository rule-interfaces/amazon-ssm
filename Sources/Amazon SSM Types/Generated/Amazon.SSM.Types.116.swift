import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOpsItemEventsResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextToken")
        public var nextToken: String?
        @Named("Summaries")
        public var summaries: [Amazon.SSM.OpsItemEventSummary]?

        public init(nextToken: String? = nil, summaries: [Amazon.SSM.OpsItemEventSummary]? = nil) {
            self.nextToken = nextToken
            self.summaries = summaries
        }
    }
}
