import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetResourcePoliciesResponseEntry: Hashable, Sendable, JSON.Coded {
        @Named("PolicyId")
        public var policyId: String?
        @Named("PolicyHash")
        public var policyHash: String?
        @Named("Policy")
        public var policy: String?

        public init(policyId: String? = nil, policyHash: String? = nil, policy: String? = nil) {
            self.policyId = policyId
            self.policyHash = policyHash
            self.policy = policy
        }
    }
}
