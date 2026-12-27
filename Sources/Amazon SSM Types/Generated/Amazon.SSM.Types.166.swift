import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceDataSyncAwsOrganizationsSource: Hashable, Sendable, JSON.Coded {
        @Named("OrganizationSourceType")
        public var organizationSourceType: String
        @Named("OrganizationalUnits")
        public var organizationalUnits: [Amazon.SSM.ResourceDataSyncOrganizationalUnit]?

        public init(organizationSourceType: String, organizationalUnits: [Amazon.SSM.ResourceDataSyncOrganizationalUnit]? = nil) {
            self.organizationSourceType = organizationSourceType
            self.organizationalUnits = organizationalUnits
        }
    }
}
