import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParameterInlinePolicy: Hashable, Sendable, JSON.Coded {
        @Named("PolicyText")
        public var policyText: String?
        @Named("PolicyType")
        public var policyType: String?
        @Named("PolicyStatus")
        public var policyStatus: String?

        public init(policyText: String? = nil, policyType: String? = nil, policyStatus: String? = nil) {
            self.policyText = policyText
            self.policyType = policyType
            self.policyStatus = policyStatus
        }
    }
}
