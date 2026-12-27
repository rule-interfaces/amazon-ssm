import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutResourcePolicyResponse: Hashable, Sendable, JSON.Coded {
        @Named("PolicyId")
        public var policyId: String?
        @Named("PolicyHash")
        public var policyHash: String?

        public init(policyId: String? = nil, policyHash: String? = nil) {
            self.policyId = policyId
            self.policyHash = policyHash
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterDefaultHostManagementConfigurationResult: Hashable, Sendable, JSON.Coded {
        @Named("RoleArn")
        public var roleArn: String?

        public init(roleArn: String? = nil) {
            self.roleArn = roleArn
        }
    }
}
