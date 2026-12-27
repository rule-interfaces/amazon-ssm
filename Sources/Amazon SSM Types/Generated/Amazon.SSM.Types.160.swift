import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("TenantId")
        public var tenantId: String
        @Named("ApplicationId")
        public var applicationId: String
        @Named("TenantDisplayName")
        public var tenantDisplayName: String?
        @Named("ApplicationDisplayName")
        public var applicationDisplayName: String?
        @Named("Targets")
        public var targets: Amazon.SSM.ConfigurationTargets?

        public init(tenantId: String, applicationId: String, tenantDisplayName: String? = nil, applicationDisplayName: String? = nil, targets: Amazon.SSM.ConfigurationTargets? = nil) {
            self.tenantId = tenantId
            self.applicationId = applicationId
            self.tenantDisplayName = tenantDisplayName
            self.applicationDisplayName = applicationDisplayName
            self.targets = targets
        }
    }
}
