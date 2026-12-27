import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeSessionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Sessions")
        public var sessions: [Amazon.SSM.Session]?
        @Named("NextToken")
        public var nextToken: String?

        public init(sessions: [Amazon.SSM.Session]? = nil, nextToken: String? = nil) {
            self.sessions = sessions
            self.nextToken = nextToken
        }
    }
}
