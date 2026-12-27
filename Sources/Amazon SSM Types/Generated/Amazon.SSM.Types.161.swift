import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("WorkloadIdentityPoolProvider")
        public var workloadIdentityPoolProvider: String
        @Named("ServiceAccountEmail")
        public var serviceAccountEmail: String
        @Named("OrganizationId")
        public var organizationId: String?
        @Named("Targets")
        public var targets: Amazon.SSM.GcpConfigurationTargets?

        public init(workloadIdentityPoolProvider: String, serviceAccountEmail: String, organizationId: String? = nil, targets: Amazon.SSM.GcpConfigurationTargets? = nil) {
            self.workloadIdentityPoolProvider = workloadIdentityPoolProvider
            self.serviceAccountEmail = serviceAccountEmail
            self.organizationId = organizationId
            self.targets = targets
        }
    }
}
