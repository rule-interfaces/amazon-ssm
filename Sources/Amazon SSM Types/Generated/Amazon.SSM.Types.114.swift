import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNodesSummaryResult: Hashable, Sendable, JSON.Coded {
        @Named("Summary")
        public var summary: [[String: String]]?
        @Named("NextToken")
        public var nextToken: String?

        public init(summary: [[String: String]]? = nil, nextToken: String? = nil) {
            self.summary = summary
            self.nextToken = nextToken
        }
    }
}
