import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetResourcePoliciesResponse: Hashable, Sendable, JSON.Coded {
        @Named("NextToken")
        public var nextToken: String?
        @Named("Policies")
        public var policies: [Amazon.SSM.GetResourcePoliciesResponseEntry]?

        public init(nextToken: String? = nil, policies: [Amazon.SSM.GetResourcePoliciesResponseEntry]? = nil) {
            self.nextToken = nextToken
            self.policies = policies
        }
    }
}
